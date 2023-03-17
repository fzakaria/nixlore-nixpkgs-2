From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: generate frameworks.nix
Date: Fri, 17 Mar 2023 14:52:58 +0000
Message-ID: <196197.rc1140340145@nixpkgs.nixlore.dev>
In-Reply-To: <196197.patch.a0537d633fdb@nixpkgs.nixlore.dev>
References: <196197@nixpkgs.nixlore.dev> <196197.patch.a0537d633fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196197#discussion_r1140340145
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/gen-frameworks.py b/pkgs/os-specific/darwin/gen-frameworks.py
> @@ -0,0 +1,147 @@
> [...]
> +    frameworks = [
> +        framework.removesuffix(".framework")
> +        for framework in os.listdir(f"{sdk}/System/Library/Frameworks")
> +        if not framework.startswith("_")
> +    ]
> +    frameworks.sort()
> +
> +    # Determine the longest ame for padding output.

```suggestion
    # Determine the longest name for padding output.
```
