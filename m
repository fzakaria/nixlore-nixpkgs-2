From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: init at 20220107
Date: Tue, 18 Jan 2022 14:51:30 +0000
Message-ID: <150763.rc786835439@nixpkgs.nixlore.dev>
In-Reply-To: <150763.patch.6d8b9679dcec@nixpkgs.nixlore.dev>
References: <150763@nixpkgs.nixlore.dev> <150763.patch.6d8b9679dcec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150763#discussion_r786835439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "signalbackup-tools";
> +  version = "20220107";
> +
> +  src = fetchFromGitHub {
> +    owner = "bepaald";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sB8/xQgSORtwupcwSejKUhHoz04exdYS0ymefw9wXDQ=";

sri hashes should retain the sha256- prefix.
