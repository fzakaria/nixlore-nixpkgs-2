From: "Aegyo" <Aegyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Mon, 06 Sep 2021 22:10:45 +0000
Message-ID: <136751.rc703081485@nixpkgs.nixlore.dev>
In-Reply-To: <136751.patch.6c6435090571@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev> <136751.patch.6c6435090571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#discussion_r703081485
X-GitHub-Login: Aegyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/taoup/default.nix b/pkgs/tools/misc/taoup/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +        cp taoup-fortune $out/bin
> +        chmod +x $out/bin/taoup-fortune
> +  '';
> +
> +  meta = {
> +    description = "The Tao of Unix Programming (Ruby-powered ANSI colored fortunes)";
> +    homepage = "https://github.com/globalcitizen/taoup";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
