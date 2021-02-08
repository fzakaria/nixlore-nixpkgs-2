From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Mon, 08 Feb 2021 23:13:47 +0000
Message-ID: <111975.c775526440@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-775526440
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks that fixed the build process. On run:
```
/nix/store/54imygzblxfvirqdwy6pagdykaxjgy8b-bazel-3.7.2/bin/execlog -h                                                                                                                                         
/nix/store/54imygzblxfvirqdwy6pagdykaxjgy8b-bazel-3.7.2/bin/execlog: Cannot locate runfiles directory. (Set $JAVA_RUNFILES to inhibit searching.)
```
Seems like bin/bazel does a bit of magic upon start so not sure how to accomplish something similar or what's the best strategy there.
