From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy-language-server: init at 2023-03-20
Date: Mon, 28 Aug 2023 11:52:56 +0000
Message-ID: <250945.c1695561162@nixpkgs.nixlore.dev>
In-Reply-To: <250945@nixpkgs.nixlore.dev>
References: <250945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250945#issuecomment-1695561162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/7258858/ca917dad-69a0-4d8d-893b-9518f2b4ce26)

which then leads to

https://logs.ofborg.org/?key=nixos/nixpkgs.250945&attempt_id=4392a35e-19be-4055-8f09-6c1f83b94fb7
```
<-------------> 0% EXECUTING [7s]> IDLE> IDLE> :compileJava> IDLE<-------------> 0% EXECUTING [8s]<=====--------> 41% EXECUTING [8s]> :shadowJar<=====--------> 41% EXECUTING [9s]<=====--------> 41% EXECUTING [10s]<======-------> 50% EXECUTING [10s]> :compileTestJava > Resolve dependencies of :testCompileClasspath > junit-bom-> :compileTestJava
> Task :compileTestJava
Note: /build/source/src/test/java/net/prominic/groovyls/util/FileContentsTrackerTests.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
<========-----> 66% EXECUTING [10s]> IDLE> IDLE> IDLE> IDLE<=========----> 75% EXECUTING [10s]> :test > 0 tests completed<=========----> 75% EXECUTING [11s]> :test > Executing test net.prominic.groovyls.GroovyServicesCompletionTests<=========----> 75% EXECUTING [12s]> :test > 1 test completed> :test > 2 tests completed> :test > 3 tests completed<=========----> 75% EXECUTING [13s]> :test > 4 tests completed> :test > 5 tests completed> :test > 6 tests completed> :test > 7 tests completed> :test > 8 tests completed> :test > 9 tests completed<=========----> 75% EXECUTING [14s]> :test > 10 tests completed> :test > 11 tests completed> :test > 12 tests completed> :test > 13 tests completed> :test > 14 tests completed> :test > 15 tests completed> :test > 16 tests completed<=========----> 75% EXECUTING [15s]> :test > 17 tests completed> :test > 18 tests completed> :test > 19 tests completed> :test > Executing test net.prominic.groovyls.GroovyServicesDefinitionTests> :test > 20 tests completed> :test > 21 tests completed> :test > 22 tests completed> :test > 23 tests completed<=========----> 75% EXECUTING [16s]> :test > 24 tests completed> :test > 25 tests completed> :test > 26 tests completed> :test > 27 tests completed> :test > 28 tests completed> :test > 29 tests completed> :test > 30 tests completed<=========----> 75% EXECUTING [17s]> :test > 31 tests completed> :test > 32 tests completed> :test > 33 tests completed> :test > 34 tests completed> :test > 35 tests completed> :test > 36 tests completed> :test > Executing test net.prominic.groovyls.GroovyServicesSignatureHelpTests> :test > 37 tests completed<=========----> 75% EXECUTING [18s]> :test > 38 tests completed> :test > 39 tests completed> :test > Executing test net.prominic.groovyls.GroovyServicesTypeDefinitionTest> :test > 40 tests completed> :test > 41 tests completed> :test > 42 tests completed> :test > 43 tests completed> :test > 44 tests completed<=========----> 75% EXECUTING [19s]> :test > 45 tests completed> :test > 46 tests completed> IDLE> :test
BUILD SUCCESSFUL in 20s
5 actionable tasks: 5 executed
<-------------> 0% WAITING> IDLE> IDLE> :test> IDLE@nix { "action": "setPhase", "phase": "installPhase" }
installing
sh: line 112: /build/tmp.A5hrYQwJsN/caches/7.6.2/workerMain/gradle-worker.jar: Permission denied
error: builder for '/nix/store/8hlgi44d450nxxvhnlvjaiqii7crwhyb-groovy-language-server-deps-unstable-2023-03-20.drv' failed with exit code 126;
```
