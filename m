From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sat, 30 Jan 2021 16:11:48 +0000
Message-ID: <111299.rc567265688@nixpkgs.nixlore.dev>
In-Reply-To: <111299.patch.cfd0e90f31bd@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev> <111299.patch.cfd0e90f31bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#discussion_r567265688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nikto/default.nix b/pkgs/tools/networking/nikto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "nikto";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sullo";
> +    repo = "nikto";
> +    rev = "c83d0461edd75c02677dea53da2896644f35ecab";

Can you request tags upstream? This makes updating much easier.
