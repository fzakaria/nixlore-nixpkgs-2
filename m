From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix LibraryExecutablesPath
Date: Sun, 29 May 2022 16:01:22 +0000
Message-ID: <175306.c1140477677@nixpkgs.nixlore.dev>
In-Reply-To: <175306@nixpkgs.nixlore.dev>
References: <175306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175306#issuecomment-1140477677
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you mean

```
+        } else if (cmHasLiteralPrefix(e, "libexec") || cmHasLiteralPrefix(e, "./libexec")) {
+          result += std::getenv("dev");
```

I don't know if this is the right way.
