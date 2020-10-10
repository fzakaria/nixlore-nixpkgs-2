From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libwebrtc
Date: Sat, 10 Oct 2020 17:22:19 +0000
Message-ID: <100062.c706583274@nixpkgs.nixlore.dev>
In-Reply-To: <100062@nixpkgs.nixlore.dev>
References: <100062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100062#issuecomment-706583274
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that particular case I got a binary, I'd either need to patchelf it or create a FHS, right?

Yeah, running the `autoPatchelf` command manually might be the best/easiest approach (see `autoPatchelfHook` in https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks). There might be an even better approach but I never really looked into those things (/ luckily never needed them much).

> This is getting complicated...

Yeah, unfortunately this'll be a huge PITA to get packaged with Nix :o
