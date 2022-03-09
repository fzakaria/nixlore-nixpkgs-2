From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Wed, 09 Mar 2022 11:32:20 +0000
Message-ID: <163431.c1062827542@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#issuecomment-1062827542
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some weird error on my local build that seems to be looped indefinitely: (i've rerun my local build with `-L`)
```
plantuml-server> [INFO] --- maven-compiler-plugin:3.8.1:compile (default-compile) @ plantumlservlet ---
plantuml-server> [INFO] Changes detected - recompiling the module!
plantuml-server> [INFO] Compiling 18 source files to /build/source/target/classes
plantuml-server> [INFO] ------------------------------------------------------------------------
plantuml-server> [INFO] BUILD FAILURE
plantuml-server> [INFO] ------------------------------------------------------------------------
plantuml-server> [INFO] Total time:  1.490 s
plantuml-server> [INFO] Finished at: 2022-03-09T11:30:36Z
plantuml-server> [INFO] ------------------------------------------------------------------------
plantuml-server> [ERROR] Failed to execute goal org.apache.maven.plugins:maven-compiler-plugin:3.8.1:compile (default-compile) on project plantumlservlet: Fatal error compiling: invalid target release: 11 -> [Help 1]
plantuml-server> [ERROR]
plantuml-server> [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
plantuml-server> [ERROR] Re-run Maven using the -X switch to enable full debug logging.
plantuml-server> [ERROR]
plantuml-server> [ERROR] For more information about the errors and possible solutions, please read the following articles:
plantuml-server> [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
plantuml-server> timeout, restart maven to continue downloading

```
