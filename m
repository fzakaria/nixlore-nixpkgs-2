From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sun, 26 Feb 2023 08:57:34 +0000
Message-ID: <218300.c1445302197@nixpkgs.nixlore.dev>
In-Reply-To: <218300@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#issuecomment-1445302197
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eken-beep 

```
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=stringop-truncation"
+  ];
+

```
you can disable that warning to get the build working, although it almost looks like a bug that should be reported upstream.

once it builds are you able to test it ? eg run it
