From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gmic:_3.2.0_=E2=86=92_3.2.1?=
Date: Sun, 19 Feb 2023 05:40:22 +0000
Message-ID: <217086.c1435875771@nixpkgs.nixlore.dev>
In-Reply-To: <217086@nixpkgs.nixlore.dev>
References: <217086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217086#issuecomment-1435875771
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
...
3 packages failed to build:
gimp-with-plugins gimpPlugins.gmic gmic-qt

3 packages built:
darktable gmic photoprism
```

Not everything built, but it's an improvement upon #217015 where the latter 3 failed to build. darktable is the heart of the build failure on my machine.
