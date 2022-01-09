From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sun, 09 Jan 2022 00:59:38 +0000
Message-ID: <154026.rc780722185@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780708569@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780708569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780722185
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  preCheck = ''
> +    cd cylp/tests
> +    rm __init__.py
> +  '';
> +
> +  # https://github.com/coin-or/CyLP/commit/e5bab3cca81c0ad9886bcd8127923a436bcdaf9b
> +  disabledTestPaths = [
> +    "test_MIP.py"

Was the upstream warned about this lack of updates?

You do not need to run your own tests here, in this particular case it is the upstream that is in error.
