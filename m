From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.flask-testing: disable failing tests
Date: Mon, 25 Apr 2022 22:36:49 +0000
Message-ID: <170243.rc858078575@nixpkgs.nixlore.dev>
In-Reply-To: <170243.patch.9f4d90d7380b@nixpkgs.nixlore.dev>
References: <170243@nixpkgs.nixlore.dev> <170243.patch.9f4d90d7380b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170243#discussion_r858078575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
> @@ -104,16 +104,23 @@ buildPythonPackage rec {
> [...]
>    disabledTests = [
> -    "test_notifications"  # requires running service.
> -    "test_invite"         # requires running service.
> -    "test_invitation_email_failure" # requires dns resolution
> +    # Requires running service
> +    "test_notifications"
> +    "test_invite"
> +    # Tests are failing

That very vague.
