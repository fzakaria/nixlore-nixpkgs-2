From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: init at 20220924
Date: Thu, 20 Jul 2023 23:32:49 +0000
Message-ID: <244592.rc1270097773@nixpkgs.nixlore.dev>
In-Reply-To: <244592.patch.d7874625cba5@nixpkgs.nixlore.dev>
References: <244592@nixpkgs.nixlore.dev> <244592.patch.d7874625cba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244592#discussion_r1270097773
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xssstate/default.nix b/pkgs/tools/X11/xssstate/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  name = "xssstate";
> +  #
> +  # Use the date of the last commit, since there were bug fixes after the 1.1
> +  # release.
> +  #
> +  version = "20220924";
> +  src = fetchgit {
> +    url = "https://git.suckless.org/xssstate/";

```suggestion
    url = "https://git.suckless.org/xssstate/";
    rev = "5d8e9b49ce2970f786f1e5aa12bbaae83900453f";
```
