From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-desktop: make deterministic
Date: Sun, 19 Dec 2021 19:15:19 +0000
Message-ID: <151356.c997445620@nixpkgs.nixlore.dev>
In-Reply-To: <151356@nixpkgs.nixlore.dev>
References: <151356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151356#issuecomment-997445620
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i also set the `gnome_distributor` in this pr as its a simple&safe change
```diff
-  <distributor>GNOME.Org</distributor>
-  <date>2021-11-23</date>
+  <distributor>NixOS</distributor>
+  <!--<date></date>-->
```
