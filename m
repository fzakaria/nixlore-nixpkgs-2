From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sun, 17 Apr 2022 17:27:13 +0000
Message-ID: <127367.rc851783374@nixpkgs.nixlore.dev>
In-Reply-To: <127367.patch.d67d4ee6a197@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev> <127367.patch.d67d4ee6a197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#discussion_r851783374
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -1798,6 +1798,29 @@
> [...]
> +      <listitem>
> +        <para>
> +          When setting
> +          <link linkend="opt-i18n.inputMethod.enabled">i18n.inputMethod.enabled</link>
> +          to <literal>fcitx5</literal>, it no longer creates
> +          coresponding systemd user services. It now relies on XDG
> +          autostart files to start and work properly in your desktop
> +          seesions. If your are using only a window manager without a

```suggestion
          sessions. If you are using only a window manager without a
```
