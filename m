From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Don't use bundled ripgrep by default
Date: Fri, 24 Dec 2021 19:10:15 +0000
Message-ID: <151918.rc775069088@nixpkgs.nixlore.dev>
In-Reply-To: <151918.rc774817027@nixpkgs.nixlore.dev>
References: <151918@nixpkgs.nixlore.dev> <151918.rc774817027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151918#discussion_r775069088
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -16,6 +16,9 @@
>  # sourceExecutableName is the name of the binary in the source archive, over
>  # which we have no control
>  , sourceExecutableName ? executableName
> +
> +, useBundledRipgrep ? false

nit: could we also change the name `useBundledRipgrep`? it wasn't immediately clear to me what "bundled" meant in this context. What about something more explicit like `useNixpkgsRipgrep` or `useVSCodeRipgrep`?
