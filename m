From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 15:49:58 +0000
Message-ID: <89731.c695291121@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695291121
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So @gebner we don't aim for a `1.rebuild-linux: 1-10` label? Is a successful "build" considered OK? Many such "builds" are just wrappings of `java -jar` and when tested the executables don't really work as expected.
