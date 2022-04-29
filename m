From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.flask-testing: disable failing tests
Date: Fri, 29 Apr 2022 06:29:16 +0000
Message-ID: <170243.rc861490041@nixpkgs.nixlore.dev>
In-Reply-To: <170243.rc858078575@nixpkgs.nixlore.dev>
References: <170243@nixpkgs.nixlore.dev> <170243.rc858078575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170243#discussion_r861490041
X-GitHub-Login: fabaff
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

Update, thanks.
