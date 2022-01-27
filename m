From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qelectrotech: init at 0.8.0
Date: Thu, 27 Jan 2022 17:52:47 +0000
Message-ID: <156926.rc793861697@nixpkgs.nixlore.dev>
In-Reply-To: <156926.patch.946aa7b5bd5f@nixpkgs.nixlore.dev>
References: <156926@nixpkgs.nixlore.dev> <156926.patch.946aa7b5bd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156926#discussion_r793861697
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qelectrotech/default.nix b/pkgs/applications/misc/qelectrotech/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +}:
> +
> +mkDerivation rec {
> +  pname = "qelectrotech";
> +  version = "0.8.0";
> +
> +  src = fetchzip {
> +    url = "https://git.tuxfamily.org/qet/qet.git/snapshot/qet-0.8.0.tar.gz";

I'll add a change to use the `version` variable here
