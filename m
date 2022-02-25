From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Fri, 25 Feb 2022 14:24:28 +0000
Message-ID: <161837.c1050896605@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#issuecomment-1050896605
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran a build for `libxmlb` with GitHub Actions (macos-latest), the build fails with:

```
ld: unknown option: --version-script
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

Full log: https://gist.github.com/bobby285271/233e2a9255ed6fea49d5b2b26e0f7ad1

Search result of `--version-script`: https://github.com/hughsie/libxmlb/blob/aa48a24e872dc47375952d7eb1dc6ff7430bc09d/src/meson.build#L41

@NixOS/darwin-maintainers Can someone offer a help to fix the build for `libxmlb` on darwin? I am sorry but I am really not sure how to deal with this. Thanks a lot!
