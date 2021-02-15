From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Mon, 15 Feb 2021 02:10:56 +0000
Message-ID: <107838.rc575908483@nixpkgs.nixlore.dev>
In-Reply-To: <107838.rc575889819@nixpkgs.nixlore.dev>
References: <107838@nixpkgs.nixlore.dev> <107838.rc575889819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838#discussion_r575908483
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -72,26 +78,184 @@ buildPythonPackage rec {
> [...]
> +      "tests/test_swf/models/test_workflow_execution.py"
> +      "tests/test_swf/responses/test_activity_tasks.py"
> +      "tests/test_swf/responses/test_activity_types.py"
> +      "tests/test_swf/responses/test_decision_tasks.py"
> +      "tests/test_swf/responses/test_domains.py"
> +      "tests/test_swf/responses/test_timeouts.py"
> +      "tests/test_swf/responses/test_workflow_executions.py"
> +      "tests/test_swf/responses/test_workflow_types.py"

Maybe we should just merge this without using disabledTestFiles/disabledTestPaths for now (just with pytestFlagsArray of ["--ignore A" "--ignore B" ...]) and then sort it out again when the dust settles?
