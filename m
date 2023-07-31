From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Mon, 31 Jul 2023 12:07:44 +0000
Message-ID: <246203.rc1279200663@nixpkgs.nixlore.dev>
In-Reply-To: <246203.patch.242f0e9640f6@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev> <246203.patch.242f0e9640f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#discussion_r1279200663
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -100,6 +100,8 @@
>  
>  - The binary of the package `cloud-sql-proxy` has changed from `cloud_sql_proxy` to `cloud-sql-proxy`.
>  
> +- Emacs was upgraded from version 28 to 29. This includes many major aditiions, most notably the pgtk variant for Wayland users which is available under the attribute `emacs-pgtk`.

```suggestion
- Emacs was upgraded from version 28 to 29. This includes many major additions, most notably `tree-sitter` support (enabled by default) and the pgtk variant for Wayland users which is available under the attribute `emacs-pgtk`.
```
