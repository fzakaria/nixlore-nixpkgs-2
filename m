From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.jaxlib: NVIDIA GPU not detected correctly
Date: Tue, 25 Jan 2022 21:21:06 +0000
Message-ID: <156767.c1021619702@nixpkgs.nixlore.dev>
In-Reply-To: <156767@nixpkgs.nixlore.dev>
References: <156767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156767#issuecomment-1021619702
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, that's tricky. I'd like to avoid relying on overlays if at all possible, but I do see what you mean here... I'll try to see how far I can get patching the packages to avoid the explicit jaxlib dependency and go from there. IIUC they aren't supposed to be directly depending on jaxlib to begin with.
