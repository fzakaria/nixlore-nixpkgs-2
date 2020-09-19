From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 12:05:03 +0000
Message-ID: <89731.c695205162@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695205162
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to do this as well because of https://discourse.nixos.org/t/remove-hardcoded-dependency-of-sbt-on-jdk8/9053

I've rebased this PR to master and evaluation almost passes.  Many packages fail to evaluate because `openjdk14.jre` doesn't exist (adding it to passthru doesn't work either because there's no `jre` directory now...).
