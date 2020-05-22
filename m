From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard-go: binary has wrong name, breaks wireguard-tools
Date: Fri, 22 May 2020 08:43:32 +0000
Message-ID: <88567.c632575439@nixpkgs.nixlore.dev>
In-Reply-To: <88567@nixpkgs.nixlore.dev>
References: <88567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88567#issuecomment-632575439
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to override the buildPhase in `buildGoPackage` to run make. However in this case it might be easier to just perform the remame with a `mv` in `postInstall`.
