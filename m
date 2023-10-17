From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Tue, 17 Oct 2023 09:46:54 +0000
Message-ID: <259855.c1766061816@nixpkgs.nixlore.dev>
In-Reply-To: <259855@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#issuecomment-1766061816
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still having some trouble...
```console
[nix-shell:~/.cache/nixpkgs-review/pr-259855-1/results/xpipe]$ bin/xpipe version
java.io.IOException: Cannot run program "/nix/store/n3lxnih9wxx49fr0jhzjdiv8rb25rswq-xpipe-1.6.0/opt/xpipe/app/bin/xpiped": error=2, No such file or directory
        at java.base@21/java.lang.ProcessBuilder.start(ProcessBuilder.java:1170)
        at java.base@21/java.lang.ProcessBuilder.start(ProcessBuilder.java:1089)
        at io.xpipe.core.util.XPipeInstallation.queryLocalInstallationVersion(XPipeInstallation.java:192)
        at io.xpipe.cli.meta.VersionCommand.call(VersionCommand.java:50)
        at io.xpipe.cli.meta.VersionCommand.call(VersionCommand.java:15)
        at picocli.CommandLine.executeUserObject(CommandLine.java:2041)
        at picocli.CommandLine.access$1500(CommandLine.java:148)
        at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2461)
        at picocli.CommandLine$RunLast.handle(CommandLine.java:2453)
        at picocli.CommandLine$RunLast.handle(CommandLine.java:2415)
        at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2273)
        at picocli.CommandLine$RunLast.execute(CommandLine.java:2417)
        at picocli.CommandLine.execute(CommandLine.java:2170)
        at io.xpipe.cli.XPipeCommand.execute(XPipeCommand.java:57)
        at io.xpipe.cli.Main.mainInternal(Main.java:31)
        at io.xpipe.cli.Main.main(Main.java:12)
        at java.base@21/java.lang.invoke.LambdaForm$DMH/sa346b79c.invokeStaticInit(LambdaForm$DMH)
Caused by: java.io.IOException: error=2, No such file or directory
        at java.base@21/java.lang.ProcessImpl.forkAndExec(Native Method)
        at java.base@21/java.lang.ProcessImpl.<init>(ProcessImpl.java:295)
        at java.base@21/java.lang.ProcessImpl.start(ProcessImpl.java:225)
        at java.base@21/java.lang.ProcessBuilder.start(ProcessBuilder.java:1126)
        ... 16 more
```
