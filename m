From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surelog: init at 1.35
Date: Sat, 20 Aug 2022 23:28:47 +0000
Message-ID: <185626.c1221425700@nixpkgs.nixlore.dev>
In-Reply-To: <185626@nixpkgs.nixlore.dev>
References: <185626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185626#issuecomment-1221425700
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled Darwin for now, as running the binary seems to result in a segmentation fault on the built server, but I don't have any way to test that on my own as I don't have a Darwin machine. So changed

```patch
-    platforms = platforms.unix;
+    platforms = platforms.linux;
```
