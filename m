From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Build with Draco support
Date: Wed, 26 Jul 2023 13:01:17 +0000
Message-ID: <245535.c1651760985@nixpkgs.nixlore.dev>
In-Reply-To: <245535@nixpkgs.nixlore.dev>
References: <245535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245535#issuecomment-1651760985
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! I'll give it a spin later in the evening.

Another option would be to leave draco out of the build like before and patch the extension to point to the nix store path of the standalone draco package. I believe from a Nixpkgs perspective this would be preferred, too. The main question is how stable the API/ABI of draco is...
