From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: use resholvePackage
Date: Sat, 29 Jan 2022 01:01:54 +0000
Message-ID: <154190.rc794974595@nixpkgs.nixlore.dev>
In-Reply-To: <154190.patch.b253b1566701@nixpkgs.nixlore.dev>
References: <154190@nixpkgs.nixlore.dev> <154190.patch.b253b1566701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154190#discussion_r794974595
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -1,18 +1,43 @@
> [...]
>    nativeBuildInputs = [ installShellFiles ];
>  
>    src = fetchFromGitHub {
>      owner  = "TheLocehiliosan";
>      repo   = "yadm";
>      rev    = version;
> -    sha256 = "sha256-bgiRBlqEjDq0gQ0+aUWpFDeE2piFX3Gy2gEAXgChAOk=";
> +    hash   = "sha256-bgiRBlqEjDq0gQ0+aUWpFDeE2piFX3Gy2gEAXgChAOk=";

not sure why you changed that from sha256 to hash
