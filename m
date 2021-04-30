From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Fri, 30 Apr 2021 12:14:00 +0000
Message-ID: <120800.rc623830047@nixpkgs.nixlore.dev>
In-Reply-To: <120800.patch.2008b4f9f450@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev> <120800.patch.2008b4f9f450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#discussion_r623830047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/undistract-me/default.nix b/pkgs/shells/bash/undistract-me/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Don't block the terminal when notification sound is played
> +    #
> +    # See https://github.com/jml/undistract-me/pull/69
> +    (fetchpatch {
> +      url = "https://github.com/jml/undistract-me/pull/71/commits/2356ebbe8bf2bcb4b95af1ae2bcdc786ce7cc6e8.patch";

```suggestion
      url = "https://github.com/jml/undistract-me/commit/2356ebbe8bf2bcb4b95af1ae2bcdc786ce7cc6e8.patch";
```
