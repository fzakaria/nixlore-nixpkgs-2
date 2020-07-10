From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Fri, 10 Jul 2020 09:13:04 +0000
Message-ID: <91758.c656574378@nixpkgs.nixlore.dev>
In-Reply-To: <91758@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#issuecomment-656574378
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
coursier install bloop --only-prebuilt=true --verbose
Using install directory /Users/lclaude/Library/Application Support/Coursier/bin
https://repo1.maven.org/maven2/io/get-coursier/apps/maven-metadata.xml
  No new update since 2020-06-30 14:51:44
Found app bloop in channel io.get-coursier:apps
https://repo1.maven.org/maven2/org/scala-lang/scala-library/maven-metadata.xml
  No new update since 2020-06-25 23:27:11
https://repo1.maven.org/maven2/ch/epfl/scala/bloopgun_2.12/maven-metadata.xml
  No new update since 2020-07-01 00:19:57
https://repo1.maven.org/maven2/ch/epfl/scala/bloopgun_2.12/maven-metadata.xml
  No new update since 2020-07-01 00:19:57
Found prebuilt launcher at https://github.com/scalacenter/bloop/releases/download/v1.4.3/bloop-x86_64-apple-darwin (37.2 MiB)
Wrote /Users/lclaude/Library/Application Support/Coursier/bin/.bloop.part
Wrote /Users/lclaude/Library/Application Support/Coursier/bin/bloop
Wrote /Users/lclaude/Library/Application Support/Coursier/bin/.bloop.aux
Wrote bloop

❯ which bloop
/Users/lclaude/Library/Application Support/Coursier/bin/bloop
❯ bloop about
No server running at 127.0.0.1:8212, let's fire one...
Resolving ch.epfl.scala:bloop-frontend_2.12:1.4.3...
Starting bloop server at 127.0.0.1:8212...
Attempting a connection to the server...
Attempting a connection to the server...
Attempting a connection to the server...
Attempting a connection to the server...
Attempting a connection to the server...
Attempting a connection to the server...
Attempting a connection to the server...
bloop v1.4.3

Using Scala v2.12.8 and Zinc v1.3.0-M4+45-d4354be3
Running on Java JDK v11.0.1 (/nix/store/sm4xb0ggmxy6sn5ahbkmrm53v8hv4lj6-zulu11.2.3-jdk11.0.1)
  -> Supports debugging user code, Java Debug Interface (JDI) is available.
Maintained by the Scala Center (Jorge Vicente Cantero, Martin Duhem)

```
