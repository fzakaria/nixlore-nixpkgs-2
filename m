From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Mon, 03 Oct 2022 22:56:57 +0000
Message-ID: <191369.rc986300608@nixpkgs.nixlore.dev>
In-Reply-To: <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r986300608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
> @@ -0,0 +1,65 @@
> [...]
> +    "--pname",
> +    default=os.environ.get("UPDATE_NIX_PNAME"),
> +    required="UPDATE_NIX_PNAME" not in os.environ,
> +    help="name of the package",
> +)
> +parser.add_argument(
> +    "--attr-path",
> +    default=os.environ.get("UPDATE_NIX_ATTR_PATH"),

```suggestion
    default=os.environ.get("UPDATE_NIX_ATTR_PATH"),
    required="UPDATE_NIX_ATTR_PATH" not in os.environ,
```
