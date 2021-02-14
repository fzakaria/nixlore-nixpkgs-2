From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Sun, 14 Feb 2021 20:15:55 +0000
Message-ID: <107838.rc575858731@nixpkgs.nixlore.dev>
In-Reply-To: <107838.rc575858511@nixpkgs.nixlore.dev>
References: <107838@nixpkgs.nixlore.dev> <107838.rc575858511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838#discussion_r575858731
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -72,26 +78,180 @@ buildPythonPackage rec {
> [...]
> -              -e test_invoke_event_function \
> -              -e test_invoke_function_from_dynamodb \
> -              -e test_invoke_function_from_sqs \
> -              -e test_invoke_lambda_error \
> -              -e test_invoke_async_function \
> -              -e test_passthrough_requests
> -  '';
> +  pytestFlagsArray = [

I think when I made this PR it hadn't landed yet, or at least I didn't know about it. But yes.
