From: "CardboardTurkey" <CardboardTurkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add wrapGAppsHook to hugin
Date: Thu, 23 Feb 2023 11:31:58 +0000
Message-ID: <217828.c1441603004@nixpkgs.nixlore.dev>
In-Reply-To: <217828@nixpkgs.nixlore.dev>
References: <217828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217828#issuecomment-1441603004
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested. Without this fix clicking "Load images" causes crash for me with:

```
(hugin:17334): GLib-GIO-ERROR **: 11:12:38.482: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

No such crash with fix (when running in nix-shell pointing to this branch)!
