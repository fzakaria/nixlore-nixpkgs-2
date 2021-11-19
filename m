From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Fri, 19 Nov 2021 15:54:01 +0000
Message-ID: <146430.rc753316738@nixpkgs.nixlore.dev>
In-Reply-To: <146430.patch.cbfec29e810d@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.patch.cbfec29e810d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r753316738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      moz-phab is a custom command-line tool, which communicates to
> +      Phabricator’s API, providing several conveniences, including support for
> +      submitting series of commits.
> +    '';
> +    homepage = "https://moz-conduit.readthedocs.io/en/latest/phabricator-user.html";
> +    license = licenses.mpl20;
> +    maintainers = [ maintainers.kvark ];
> +    platforms = platforms.all;

That is technically wrong, as python only support linux and darwin as of right now but it does not make any real world difference.

```suggestion
```
