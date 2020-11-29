From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert weechat docs to commonmark
Date: Sun, 29 Nov 2020 09:33:51 +0000
Message-ID: <105322.rc532182136@nixpkgs.nixlore.dev>
In-Reply-To: <105322.patch.aa7493063a58@nixpkgs.nixlore.dev>
References: <105322@nixpkgs.nixlore.dev> <105322.patch.aa7493063a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105322#discussion_r532182136
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/weechat.section.md b/doc/builders/packages/weechat.section.md
> @@ -0,0 +1,85 @@
> [...]
> +}
> +```
> +
> +If the `configure` function returns an attrset without the `plugins` attribute, `availablePlugins` will be used automatically.
> +
> +The plugins currently available are `python`, `perl`, `ruby`, `guile`, `tcl` and `lua`.
> +
> +The python and perl plugins allows the addition of extra libraries. For instance, the `inotify.py` script in weechat-scripts requires D-Bus or libnotify, and the `fish.py` script requires pycrypto. To use these scripts, use the plugin's `withPackages` attribute:

```suggestion
The python and perl plugins allows the addition of extra libraries. For instance, the `inotify.py` script in `weechat-scripts` requires D-Bus or libnotify, and the `fish.py` script requires `pycrypto`. To use these scripts, use the plugin's `withPackages` attribute:
```
