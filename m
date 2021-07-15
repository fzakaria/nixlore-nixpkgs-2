From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 22:16:00 +0000
Message-ID: <130310.c881046296@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881046296
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suggestion:
```patch
-    packagePaths = builtins.map (l: "$out/${name}/" + l) includedLibs;
+    packagePaths = builtins.map (l: "$out/${name}/" + l + "-${version}") includedLibs;
```
