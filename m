From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: 5.7 -> 5.8
Date: Mon, 02 Jan 2023 12:44:03 +0000
Message-ID: <208679.c1368916120@nixpkgs.nixlore.dev>
In-Reply-To: <208679@nixpkgs.nixlore.dev>
References: <208679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208679#issuecomment-1368916120
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, something failed during PR request.

I am not a java programmer and I tried to update JabRef, a tool what I use for a long time.

Do someone know, what the problem could be here?
```
<======-------> 50% CONFIGURING [24s]> root project > Compiling build file 'build.gradle'<======-------> 50% CONFIGURING [25s]> root project> root project > Compiling script 'eclipse.gradle'> root project> root project > Compiling script 'eclipse.gradle'> root project> root project > Resolve dependencies of :xjc<======-------> 50% CONFIGURING [26s]> root project<=============> 100% CONFIGURING [26s]> IDLE<-------------> 0% EXECUTING [26s]> :generateBibtexmlSource<-------------> 6% EXECUTING [26s]> :generateBstGrammarSource > Resolve files of :antlr4> :generateBstGrammarSource<-------------> 6% EXECUTING [27s]<==-----------> 18% EXECUTING [27s]> :generateEndnoteSource<===----------> 25% EXECUTING [27s]> :generateMedlineSource<====---------> 31% EXECUTING [27s]> :generateModsSource<====---------> 31% EXECUTING [28s]<====---------> 37% EXECUTING [28s]> :generateSearchGrammarSource<======-------> 50% EXECUTING [28s]> :compileJava<======-------> 50% EXECUTING [29s]> :compileJava > Resolve dependencies of :compileClasspath> :compileJava > Resolve files of :compileClasspath> :compileJava<======-------> 50% EXECUTING [30s]<======-------> 50% EXECUTING [31s]<======-------> 50% EXECUTING [32s]<======-------> 50% EXECUTING [33s]<======-------> 50% EXECUTING [34s]<======-------> 50% EXECUTING [35s]<======-------> 50% EXECUTING [36s]<======-------> 50% EXECUTING [37s]<======-------> 50% EXECUTING [38s]<======-------> 50% EXECUTING [39s]<======-------> 50% EXECUTING [40s]
> Task :compileJava
/build/source/src/main/java/org/jabref/gui/mergeentries/newmergedialog/cell/FieldValueCell.java:89: error: cannot find symbol
        label.setBackground(Background.fill(Color.TRANSPARENT));
                                      ^
  symbol:   method fill(Color)
  location: class Background


<======-------> 50% EXECUTING [40s]> :compileJava<======-------> 50% EXECUTING [41s]<======-------> 50% EXECUTING [42s]Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
1 error


<======-------> 50% EXECUTING [42s]> :compileJava
> Task :compileJava FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':compileJava'.
> Compilation failed; see the compiler error output for details.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

Deprecated Gradle features were used in this build, making it incompatible with Gradle 8.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

See https://docs.gradle.org/7.6/userguide/command_line_interface.html#sec:command_line_warnings

BUILD FAILED in 43s
11 actionable tasks: 11 executed


<=======------> 56% EXECUTING [42s]> IDLE<-------------> 0% WAITING
error: builder for '/nix/store/q9972qf4s1bvsk49y23fcmy878jmr958-jabref-5.8.drv' failed with exit code 1;
       last 10 log lines:
       >
       > You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
       >
       > See https://docs.gradle.org/7.6/userguide/command_line_interface.html#sec:command_line_warnings
       >
       > BUILD FAILED in 43s
       > 11 actionable tasks: 11 executed
       > 
       > 
       > <=======------> 56% EXECUTING [42s]> IDLE<-------------> 0% WAITING
       For full logs, run 'nix log /nix/store/q9972qf4s1bvsk49y23fcmy878jmr958-jabref-5.8.drv'.

```
