From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Don't use bundled ripgrep by default
Date: Fri, 29 Jul 2022 18:18:49 +0000
Message-ID: <151918.rc933515262@nixpkgs.nixlore.dev>
In-Reply-To: <151918.rc774817027@nixpkgs.nixlore.dev>
References: <151918@nixpkgs.nixlore.dev> <151918.rc774817027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151918#discussion_r933515262
X-GitHub-Login: SuperSandro2000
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

> invaliding bug reports to upstream.

I think thats already the case tbh.

> My main concern here is difference in ripgrep versions causing issues

Yes. It would be very annoying if a ripgrep update was blocked by vscode
