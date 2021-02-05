From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slackclient: 2.5.0 -> 2.9.3, python3Packages.slack-sdk: init at 3.3.0
Date: Fri, 05 Feb 2021 13:21:24 +0000
Message-ID: <111964.rc570962286@nixpkgs.nixlore.dev>
In-Reply-To: <111964.rc570605791@nixpkgs.nixlore.dev>
References: <111964@nixpkgs.nixlore.dev> <111964.rc570605791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111964#discussion_r570962286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
> @@ -19,14 +19,14 @@
> [...]
>    src = fetchFromGitHub {
> -    owner  = "slackapi";
> -    repo   = pname;
> -    rev    = version;
> +    owner = "slackapi";
> +    repo = pname;
> +    rev = version;
>      sha256 = "1ngj1mivbln19546195k400w9yaw69g0w6is7c75rqwyxr8wgzsk";

Happens to me every once in a while as well, I'm not sure why that happens, but it should be investigated. It usually works on the second run.
