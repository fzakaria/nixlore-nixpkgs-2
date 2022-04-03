From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatweb: init at 0.5.5
Date: Sun, 03 Apr 2022 13:00:27 +0000
Message-ID: <166870.rc841219198@nixpkgs.nixlore.dev>
In-Reply-To: <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
References: <166870@nixpkgs.nixlore.dev> <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166870#discussion_r841219198
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11106,6 +11106,8 @@ with pkgs;
>  
>    wf-recorder = callPackage ../applications/video/wf-recorder { };
>  
> +  whatweb = callPackage ../tools/security/whatweb { };

```suggestion
  whatweb = callPackage ../tools/security/whatweb { };
```
I don't see how this would be used for security.
