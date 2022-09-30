From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 5.2.0 -> 5.3.1
Date: Fri, 30 Sep 2022 07:43:35 +0000
Message-ID: <192089.c1263224107@nixpkgs.nixlore.dev>
In-Reply-To: <192089@nixpkgs.nixlore.dev>
References: <192089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192089#issuecomment-1263224107
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin fails for bazel.passthru.tests (bazel 3.7.2)
```
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/remote_java_tools_darwin/java_tools/ijar/ijar, ...)": Bad CPU type in executable
```
which sounds like https://github.com/bazelbuild/bazel/issues/13944
bazel_5.passthru.tests builds ok.
