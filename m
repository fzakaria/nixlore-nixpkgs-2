From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Sat, 08 Aug 2026 17:21:45 +0000
Message-ID: <217119.c5227250574@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-5227250574
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this PR being merged to bubblewrap make any difference regarding Steam now: https://github.com/containers/bubblewrap/issues/653?

From the VR page of the NixOS wiki:
> By modifying the bubblewrap binary used for running Steam, you can allow processes in that FHS environment to acquire capabilities. This removes the need for patching the kernel directly. This may become unnecessary if [bubblewrap #653](https://github.com/containers/bubblewrap/issues/653) is merged and the flag is added to Steam's tooling.
