From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Qt: Do not require mkDerivation
Date: Wed, 13 Jan 2021 07:34:06 +0000
Message-ID: <108888.rc556314105@nixpkgs.nixlore.dev>
In-Reply-To: <108888.patch.5590e365e477@nixpkgs.nixlore.dev>
References: <108888@nixpkgs.nixlore.dev> <108888.patch.5590e365e477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108888#discussion_r556314105
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -1,102 +1,100 @@
> [...]
>    # ...
> -
>    nativeBuildInputs = [ wrapQtAppsHook ];
>  }
>  ```
> -Entries added to `qtWrapperArgs` are used to modify the wrappers created by `wrapQtAppsHook`. The entries are passed as arguments to [wrapProgram executable makeWrapperArgs](#fun-wrapProgram).
> +
> +Add entries to `qtWrapperArgs` are to modify the wrappers created by `wrapQtAppsHook`:

```suggestion
Add entries to `qtWrapperArgs` to modify the wrappers created by `wrapQtAppsHook`:
```
