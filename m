From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010-editor: init at 12.0.1
Date: Fri, 03 May 2024 07:13:00 +0000
Message-ID: <145896.rc1588821902@nixpkgs.nixlore.dev>
In-Reply-To: <145896.patch.a7db7804185e@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev> <145896.patch.a7db7804185e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896#discussion_r1588821902
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/010-editor/default.nix b/pkgs/applications/editors/010-editor/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      desktopName = "010 Editor";
> +      comment = meta.description;

```suggestion
      comment = "Professional text editor and hex editor";
```
changes to meta shouldn't cause rebuilds
