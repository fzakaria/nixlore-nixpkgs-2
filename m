From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Mon, 16 Jan 2023 12:22:17 +0000
Message-ID: <210701.c1383976340@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#issuecomment-1383976340
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah okay than I'll add these two lines again, that makes sense :)

I changed
```
-    else if isBool v then toString (if v then 1 else 0)
+    else if isBool v then toString v
```
Which translates to 1 or 0 too and works for me as well :)
