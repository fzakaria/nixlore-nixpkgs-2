From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Sat, 10 Aug 2024 15:40:52 +0000
Message-ID: <177908.c2282189587@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-2282189587
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For one thing, I suspect we'll have to introduce a separate attribute (like `_apptainer-derandomized` or `_siftool-derandomized`; #279250) for a tool patched to leave out all the UUIDs and the timestamps, and it's probably not worth it to maintain patches for both forks...

How does patching Apptainer and SingularityCE (the `apptainer` and `singularity` part) make it difficult to choose between Apptainer and SingularityCE for building images (the `singularity-tools` part)? We could define `apptainer` and `singularity` separately if their build flow differs too much while maintaining only one `singularity-tools` for the command-line interface they share in common.
