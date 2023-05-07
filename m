From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Sun, 07 May 2023 15:13:23 +0000
Message-ID: <202935.rc1186870350@nixpkgs.nixlore.dev>
In-Reply-To: <202935.rc1178274500@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.rc1178274500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1186870350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aw-client/default.nix b/pkgs/development/python-modules/aw-client/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  nativeCheckInputs = [ pytest ];
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # Fake home folder for tests that write to $HOME
> +    export HOME="$TMP/fake-test-home"
> +    pytest tests/test_requestqueue.py

Yes, please
