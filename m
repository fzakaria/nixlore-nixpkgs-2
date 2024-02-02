From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk-layer-shell is missing vapi file in dev
Date: Fri, 02 Feb 2024 03:41:53 +0000
Message-ID: <196173.c1922751441@nixpkgs.nixlore.dev>
In-Reply-To: <196173@nixpkgs.nixlore.dev>
References: <196173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196173#issuecomment-1922751441
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p gtk-layer-shell pkg-config
find $(pkg-config --cflags gtk-layer-shell-0 | sed -e 's/-I//g' -e 's|include/gtk-layer-shell||g')
```
shows `/nix/store/xxwyl9hmz1vgbgbm4zzvnm6m3c03dyc8-gtk-layer-shell-0.8.2-dev/share/vala/vapi/gtk-layer-shell-0.vapi` now.
