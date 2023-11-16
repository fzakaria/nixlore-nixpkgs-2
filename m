From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka (GraalVM) have broken UTF-8 support
Date: Thu, 16 Nov 2023 10:16:47 +0000
Message-ID: <260161.c1814154102@nixpkgs.nixlore.dev>
In-Reply-To: <260161@nixpkgs.nixlore.dev>
References: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161#issuecomment-1814154102
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I do find https://github.com/oracle/graal/blob/master/substratevm/src/com.oracle.svm.core/src/com/oracle/svm/core/jdk/SystemInOutErrSupport.java it's using `System.getProperty("sun.stdout.encoding")`, so I thought if I added those two into build args, maybe it'd work. And indeed it seems to work..

Thanks @sg-qwt for investigating this issue. Opened https://github.com/NixOS/nixpkgs/pull/267861 so we can have this fixed.
