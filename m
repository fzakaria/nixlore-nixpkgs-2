From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mu-repo:_1.8.1_=E2=86=92_1.8.2?=
Date: Thu, 08 Sep 2022 11:47:07 +0000
Message-ID: <189991.rc965853801@nixpkgs.nixlore.dev>
In-Reply-To: <189991.patch.d49663068c98@nixpkgs.nixlore.dev>
References: <189991@nixpkgs.nixlore.dev> <189991.patch.d49663068c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189991#discussion_r965853801
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mu-repo/default.nix b/pkgs/applications/misc/mu-repo/default.nix
> @@ -1,25 +1,30 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = mu-repo;
> +  };
> +
>    meta = with lib; {
>      description = "Tool to help in dealing with multiple git repositories";
>      homepage = "http://fabioz.github.io/mu-repo/";
>      license = licenses.gpl3;

Fix license - gpl3Plus or gpl3Only.
