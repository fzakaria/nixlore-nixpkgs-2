From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sun, 01 Nov 2020 01:25:53 +0000
Message-ID: <102265.rc515561782@nixpkgs.nixlore.dev>
In-Reply-To: <102265.rc515553563@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.rc515553563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515561782
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "timekeeper";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bburdette";
> +    repo = "TimeKeeper";
> +    rev = "363a3f0033fcca2d45b0d1f0fc74d6470c9db10d";

just figured a commit was more specific.  what if the tag is changed to point to another commit?  anyway, changed to tag.
