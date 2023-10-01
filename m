From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thedesk: remove original binary from package
Date: Sun, 01 Oct 2023 17:05:17 +0000
Message-ID: <258075.rc1342162512@nixpkgs.nixlore.dev>
In-Reply-To: <258075.patch.b2879b78cc89@nixpkgs.nixlore.dev>
References: <258075@nixpkgs.nixlore.dev> <258075.patch.b2879b78cc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258075#discussion_r1342162512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/thedesk/default.nix b/pkgs/applications/misc/thedesk/default.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
>      mv usr $out
>      mv opt $out
>  
> +    # https://github.com/NixOS/nixpkgs/issues/258048, this is not used

```suggestion
    # binary is not used and probably vulnerable to CVE(s)
```
