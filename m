From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildbot: support reload, buildbot-www-react: init 3.9
Date: Fri, 01 Sep 2023 23:03:13 +0000
Message-ID: <251302.rc1313618522@nixpkgs.nixlore.dev>
In-Reply-To: <251302.patch.6198bb8acda1@nixpkgs.nixlore.dev>
References: <251302@nixpkgs.nixlore.dev> <251302.patch.6198bb8acda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251302#discussion_r1313618522
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
> @@ -29,6 +29,42 @@
> [...]
> +
> +    # No tests
> +    doCheck = false;
> +
> +    meta = with lib; {
> +      homepage = "https://buildbot.net/";
> +      description = "Buildbot UI (React)";
> +      maintainers = with maintainers; [ ryansydnor lopsided98 ];

Did @ryansydnor @lopsided98 agree to maintain this or did you forget to remove them?
