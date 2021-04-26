From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.814 -> 1.10.3.822
Date: Mon, 26 Apr 2021 13:42:04 +0000
Message-ID: <120725.r644686700@nixpkgs.nixlore.dev>
In-Reply-To: <120725@nixpkgs.nixlore.dev>
References: <120725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120725#pullrequestreview-644686700
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code wise, LGTM.

Didn't got `nixpkgs-review` to run on this package since this also updated Lumo (that also needs a full build of Node and takes forever to run).

I did a local testing, and seems fine:

```
$ ./result/bin/clojure --version
Clojure CLI version 1.10.3.822

$ ./result/bin/clojure
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=gasp
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=gasp
Clojure 1.10.3
user=> (+ 1 1)
2
user=>
```

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
