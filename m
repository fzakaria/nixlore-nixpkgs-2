From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Fri, 30 Apr 2021 12:14:09 +0000
Message-ID: <120800.rc623830132@nixpkgs.nixlore.dev>
In-Reply-To: <120800.patch.2008b4f9f450@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev> <120800.patch.2008b4f9f450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#discussion_r623830132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/undistract-me/default.nix b/pkgs/shells/bash/undistract-me/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    # running, or connection to X server fails.
> +    #
> +    # NOTE: Without a real X server, notifications will not be
> +    # suppressed when the window running the command is focused.
> +    #
> +    # See https://github.com/jml/undistract-me/pull/71
> +    (fetchpatch {
> +      url = "https://github.com/jml/undistract-me/pull/69/commits/3f4ceaf5a4eba8e3cb02236c48247f87e3d1124f.patch";

```suggestion
      url = "https://github.com/jml/undistract-me/commit/3f4ceaf5a4eba8e3cb02236c48247f87e3d1124f.patch";
```
