From: "claudiiii" <claudiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop, element-web: init at 1.7.0
Date: Tue, 14 Jul 2020 19:00:49 +0000
Message-ID: <93134.rc454577214@nixpkgs.nixlore.dev>
In-Reply-To: <93134.rc454564522@nixpkgs.nixlore.dev>
References: <93134@nixpkgs.nixlore.dev> <93134.rc454564522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93134#discussion_r454577214
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -8,12 +8,12 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "vector-im";
>      repo = "riot-desktop";
>      rev = "v${version}";
> -    sha256 = "0l1ih7rkb0nnc79607kkg0k69j9kwqrczhgkqzsmvqxjz7pk9kgn";
> +    sha256 = "1igln0a8inxamknsds524k8k7934frc7jjn6y9bn43d0mq2j2vh4";
>    };
>    electron = electron_7;

It works with Electron 9 but mesa complains about missing iris drivers and there is no tray icon. But this might only be a problem on 20.03 and not unstable.
