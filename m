From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qodem: init at 1.0.1
Date: Tue, 11 Jan 2022 14:11:38 +0000
Message-ID: <154553.rc782182447@nixpkgs.nixlore.dev>
In-Reply-To: <154553.rc782142952@nixpkgs.nixlore.dev>
References: <154553@nixpkgs.nixlore.dev> <154553.rc782142952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154553#discussion_r782182447
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qodem/default.nix b/pkgs/tools/networking/qodem/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "klamonte";
> +    repo = "qodem";
> +    rev = "v${version}";
> +    sha256 = "NAdcTVmNrDa3rbsbxJxFoI7sz5NK5Uw+TbP+a1CdB+Q=";
> +  };
> +
> +  buildInputs = [ autoconf automake ncurses SDL gpm miniupnpc ];

Ah, ty, I wasn't sure about that one.
