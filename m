From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sat, 30 Jan 2021 16:38:19 +0000
Message-ID: <111299.rc567273754@nixpkgs.nixlore.dev>
In-Reply-To: <111299.rc567265688@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev> <111299.rc567265688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#discussion_r567273754
X-GitHub-Login: fabaff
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

There is already an [open issue](https://github.com/sullo/nikto/issues/590) for that.
