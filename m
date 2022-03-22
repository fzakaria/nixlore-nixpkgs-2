From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoadb: init at unstable-2020-06-01
Date: Tue, 22 Mar 2022 10:45:10 +0000
Message-ID: <165244.rc832027398@nixpkgs.nixlore.dev>
In-Reply-To: <165244.patch.ab3d94d38187@nixpkgs.nixlore.dev>
References: <165244@nixpkgs.nixlore.dev> <165244.patch.ab3d94d38187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165244#discussion_r832027398
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autoadb/default.nix b/pkgs/misc/autoadb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "7f8402983603a9854bf618a384f679a17cd85e2d";
> +    sha256 = "sha256-9Sv38dCtvbqvxSnRpq+HsIwF/rfLUVZbi0J+mltLres=";
> +  };
> +
> +  cargoSha256 = "sha256-fmNySuOW+2HKIOIqIv/8W41ZXSmq3hbi+11yZBbhW5Q=";
> +
> +  meta = with lib; {
> +    description = "Execute a command whenever a device is adb-connected ";

```suggestion
    description = "Execute a command whenever a device is adb-connected";
```
