From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xtreme download manager (xdm)
Date: Mon, 31 Aug 2020 14:14:08 +0000
Message-ID: <96557.c683805196@nixpkgs.nixlore.dev>
In-Reply-To: <96557@nixpkgs.nixlore.dev>
References: <96557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96557#issuecomment-683805196
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error `
building '/nix/store/rfizhz2g7al2vjbilyv7nd2mlr49b99p-xdman-0.0.1-SNAPSHOT.jar.drv'...
unpacking sources
unpacking source archive /nix/store/y3xiwixdhd4akq03z182k77k15568zp4-Xtreme-Download-Manager
source root is Xtreme-Download-Manager
patching sources
configuring
no configure script, doing nothing
building
[INFO] Scanning for projects...
[INFO]
[INFO] ----------------------------< xdman:xdman >-----------------------------
[INFO] Building xdman 0.0.1-SNAPSHOT
[INFO] --------------------------------[ jar ]---------------------------------
[INFO]
[INFO] --- maven-resources-plugin:2.6:resources (default-resources) @ xdman ---
[INFO] Using 'UTF-8' encoding to copy filtered resources.
[INFO] Copying 139 resources
[INFO]
[INFO] --- maven-compiler-plugin:3.1:compile (default-compile) @ xdman ---
[INFO] Changes detected - recompiling the module!
[INFO] Compiling 194 source files to /build/Xtreme-Download-Manager/target/classes
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.870 s
[INFO] Finished at: 2020-08-31T14:08:28Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-compiler-plugin:3.1:compile (default-compile) on project xdman: Fatal error compiling: invalid target release: 11 -> [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
builder for '/nix/store/rfizhz2g7al2vjbilyv7nd2mlr49b99p-xdman-0.0.1-SNAPSHOT.jar.drv' failed with exit code 1
error: while evaluating 'callPackageWith' at /nix/store/dy5wflhjd010iic3h3349dhs8j2g381j-nixpkgs-20.08.20/lib/customisation.nix:117:35, called from /home/scott/Documents/NixPackaging/Xtreme-Download-Manager/build.nix:14:1:
while evaluating 'makeOverridable' at /nix/store/dy5wflhjd010iic3h3349dhs8j2g381j-nixpkgs-20.08.20/lib/customisation.nix:67:24, called from /nix/store/dy5wflhjd010iic3h3349dhs8j2g381j-nixpkgs-20.08.20/lib/customisation.nix:121:8:
build of '/nix/store/rfizhz2g7al2vjbilyv7nd2mlr49b99p-xdman-0.0.1-SNAPSHOT.jar.drv' failed`
