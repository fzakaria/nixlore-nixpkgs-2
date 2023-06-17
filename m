From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: simplify --with{out}-inotify expression
Date: Sat, 17 Jun 2023 09:38:53 +0000
Message-ID: <236487.rc1233010869@nixpkgs.nixlore.dev>
In-Reply-To: <236487.patch.68fd5ff3499e@nixpkgs.nixlore.dev>
References: <236487@nixpkgs.nixlore.dev> <236487.patch.68fd5ff3499e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236487#discussion_r1233010869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
> @@ -51,11 +51,9 @@ mkDerivation rec {
>    ] ++ lib.optionals (!withGui) [

Could bump it up here.
