From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_6: 6.0.0-pre.20220720.3 -> 6.0.0
Date: Wed, 11 Jan 2023 00:45:25 +0000
Message-ID: <206934.rc1066475455@nixpkgs.nixlore.dev>
In-Reply-To: <206934.rc1066459192@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev> <206934.rc1066459192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934#discussion_r1066475455
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -159,7 +159,7 @@
>    ScreenSaver                      = {};
>    ScreenTime                       = {};
>    ScriptingBridge                  = {};
> -  Security                         = { inherit IOKit libDER; };
> +  Security                         = { inherit IOKit libDER xpc; };

Oh there already is one: https://github.com/NixOS/nixpkgs/pull/207123
