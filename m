From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Mon, 08 Feb 2021 21:57:47 +0000
Message-ID: <111975.c775490564@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-775490564
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing needed is that you add the `com_google_protobuf` to the `srcDepsSet`, just like `rules_java` for example.

Then you only need to fix this error:
```
cp: cannot stat './bazel-src/bazel-bin/src/tools/execlog/parser': No such file or directory
```
