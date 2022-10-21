From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: init at 2.41
Date: Fri, 21 Oct 2022 07:12:12 +0000
Message-ID: <183465.rc1001444676@nixpkgs.nixlore.dev>
In-Reply-To: <183465.rc950714863@nixpkgs.nixlore.dev>
References: <183465@nixpkgs.nixlore.dev> <183465.rc950714863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183465#discussion_r1001444676
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/pgbackrest/default.nix b/pkgs/tools/backup/pgbackrest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "pgbackrest";
> +  version = "2.40";
> +
> +  src = fetchFromGitHub {
> +    owner = "pgbackrest";
> +    repo = "pgbackrest";

I think I had multiple discussions in the past about this, and especially @SuperSandro2000 was against this kind of substituting everything with variables. Is there some sort of standard nowadays about this?
