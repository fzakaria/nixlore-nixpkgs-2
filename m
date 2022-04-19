From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 19:44:41 +0000
Message-ID: <169296.rc853427973@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853427973
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.3/default.nix b/pkgs/development/libraries/qt-6/6.3/default.nix
> @@ -0,0 +1,171 @@
> [...]
> +  1. Update the URL in `pkgs/development/libraries/qt-6/$VERSION/fetch.sh`.
> +  2. From the top of the Nixpkgs tree, run
> +  `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-6/$VERSION`.
> +  3. Check that the new packages build correctly.
> +  4. Commit the changes and open a pull request.
> +
> +*/
> +

We can strip this comment and move all these files from `qt-6/6.3/` to `qt-6/`.

```suggestion
```
