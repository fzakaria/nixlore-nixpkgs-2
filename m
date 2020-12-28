From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptraf-ng: 1.1.4 -> 1.2.1
Date: Mon, 28 Dec 2020 17:06:50 +0000
Message-ID: <107793.rc549418532@nixpkgs.nixlore.dev>
In-Reply-To: <107793.rc549342298@nixpkgs.nixlore.dev>
References: <107793@nixpkgs.nixlore.dev> <107793.rc549342298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107793#discussion_r549418532
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iptraf-ng/default.nix b/pkgs/applications/networking/iptraf-ng/default.nix
> @@ -1,24 +1,25 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://fedorahosted.org/releases/i/p/iptraf-ng/${pname}-${version}.tar.gz";
> -    sha256 = "02gb8z9h2s6s1ybyikywz7jgb1mafdx88hijfasv3khcgkq0q53r";
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;

Thank you @fabaff, totally right, I have no idea what I was thinking :rofl:
