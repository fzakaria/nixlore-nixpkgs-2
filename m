From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percollate: init at 4.0.2
Date: Mon, 21 Aug 2023 20:21:25 +0000
Message-ID: <250471.rc1300607289@nixpkgs.nixlore.dev>
In-Reply-To: <250471.patch.e3f46dfb1f18@nixpkgs.nixlore.dev>
References: <250471@nixpkgs.nixlore.dev> <250471.patch.e3f46dfb1f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250471#discussion_r1300607289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/percollate/default.nix b/pkgs/tools/text/percollate/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/percollate \
> +      --set PUPPETEER_EXECUTABLE_PATH ${chromium}/bin/chromium
> +  '';
> +
> +  meta = with lib; {
> +    description = "A command-line tool to turn web pages into readable PDF, EPUB, HTML, or Markdown docs.";

```suggestion
    description = "A command-line tool to turn web pages into readable PDF, EPUB, HTML, or Markdown docs";
```
