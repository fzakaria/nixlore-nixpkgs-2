From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.2105 -> 1.7.2731, support Vulkan
Date: Sat, 16 Apr 2022 10:56:53 +0000
Message-ID: <164741.c1100637766@nixpkgs.nixlore.dev>
In-Reply-To: <164741@nixpkgs.nixlore.dev>
References: <164741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164741#issuecomment-1100637766
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forced the use of X11 (and added a comment about that).
Also, I added a few dependencies that would otherwise be bundled.
If you think that this regression isn't important (plus the loss of 32 bit support, that one is not supported anymore upstream), then this can be merged.
