From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Fri, 30 Apr 2021 09:14:29 +0000
Message-ID: <120881.rc623734408@nixpkgs.nixlore.dev>
In-Reply-To: <120881.rc623729829@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev> <120881.rc623729829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#discussion_r623734408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -1,42 +1,44 @@
> [...]
>  
>    inherit doCheck;
>  
>    disabledTests = [
>      "test_gunicorn" # No "examples" directory in pypi distribution.
> -    "test_logo" # Fails to filter out "DEBUG asyncio:selector_events.py:59 Using selector: EpollSelector"
>      "test_zero_downtime" # No "examples.delayed_response.app" module in pypi distribution.
> -    "test_reloader_live" # OSError: [Errno 98] error while attempting to bind on address ('127.0.0.1', 42104)

Never mind, that doesn't happen anymore after a rebase. So it might make sense to rebase your branch on master.
