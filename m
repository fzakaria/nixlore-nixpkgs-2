From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: 6.1.7 -> 6.1.9
Date: Thu, 27 Jul 2023 01:04:59 +0000
Message-ID: <243575.rc1275622570@nixpkgs.nixlore.dev>
In-Reply-To: <243575.rc1264381282@nixpkgs.nixlore.dev>
References: <243575@nixpkgs.nixlore.dev> <243575.rc1264381282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243575#discussion_r1275622570
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/errbot/default.nix b/pkgs/applications/networking/errbot/default.nix
> @@ -49,18 +48,20 @@ in python3.pkgs.buildPythonApplication rec {
>      pytestCheckHook
>    ];
>  
> -  # Slack backend test has an import issue
> +  # errbot-backend-slackv3 has not been packaged
>    pytestFlagsArray = [ "--ignore=tests/backend_tests/slack_test.py" ];

Yes, but why not keep the diff small.
