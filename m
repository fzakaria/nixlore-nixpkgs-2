From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modelio: init at 5.1.0
Date: Mon, 10 Jan 2022 02:01:14 +0000
Message-ID: <154188.c1008486089@nixpkgs.nixlore.dev>
In-Reply-To: <154188@nixpkgs.nixlore.dev>
References: <154188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154188#issuecomment-1008486089
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/iakc9r0vkk1sn3b3m1raaymjc9vxi6ib-modelio-4.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/936facgwwidm18krhg3cpksx906d9167-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
/build/source
total 52
drwxr-xr-x 10 nixbld nixbld   260 Jan 10 01:18 .
drwx------  3 nixbld nixbld    80 Jan 10 01:18 ..
drwxr-xr-x  2 nixbld nixbld    40 Jan  1  1970 .m2
drwxr-xr-x  2 nixbld nixbld    60 Jan  1  1970 AGGREGATOR
-rw-r--r--  1 nixbld nixbld 35149 Jan  1  1970 LICENSE
drwxr-xr-x  2 nixbld nixbld   300 Jan  1  1970 README
-rw-r--r--  1 nixbld nixbld  7555 Jan  1  1970 README.asciidoc
drwxr-xr-x  5 nixbld nixbld   100 Jan  1  1970 dev-platform
drwxr-xr-x  7 nixbld nixbld   140 Jan  1  1970 doc
drwxr-xr-x  3 nixbld nixbld    60 Jan  1  1970 features
drwxr-xr-x  9 nixbld nixbld   180 Jan  1  1970 modelio
-rw-r--r--  1 nixbld nixbld  5128 Jan  1  1970 pom.xml
drwxr-xr-x  3 nixbld nixbld   160 Jan  1  1970 products
total 0
drwxr-xr-x  2 nixbld nixbld  40 Jan  1  1970 .
drwxr-xr-x 10 nixbld nixbld 260 Jan 10 01:18 ..
[INFO] Scanning for projects...
[WARNING] The POM for org.eclipse.tycho:tycho-maven-plugin:jar:1.5.0 is missing, no dependency information available
[ERROR] [ERROR] Some problems were encountered while processing the POMs:
[ERROR] Unresolveable build extension: Plugin org.eclipse.tycho:tycho-maven-plugin:1.5.0 or one of its dependencies could not be resolved: The following artifacts could not be resolved: org.eclipse.tycho:tycho-maven-plugin:jar:1.5.0, org.codehaus.plexus:plexus-utils:jar:1.1: Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.eclipse.tycho:tycho-maven-plugin:jar:1.5.0 has not been downloaded from it before. @
 @
[ERROR] The build could not read 1 project -> [Help 1]
[ERROR]
[ERROR]   The project org.modelio:modelio-aggregator:4.1.0-SNAPSHOT (/build/source/AGGREGATOR/pom.xml) has 1 error
[ERROR]     Unresolveable build extension: Plugin org.eclipse.tycho:tycho-maven-plugin:1.5.0 or one of its dependencies could not be resolved: The following artifacts could not be resolved: org.eclipse.tycho:tycho-maven-plugin:jar:1.5.0, org.codehaus.plexus:plexus-utils:jar:1.1: Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.eclipse.tycho:tycho-maven-plugin:jar:1.5.0 has not been downloaded from it before. -> [Help 2]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException
[ERROR] [Help 2] http://cwiki.apache.org/confluence/display/MAVEN/PluginManagerException
error: builder for '/nix/store/iakc9r0vkk1sn3b3m1raaymjc9vxi6ib-modelio-4.1.0.drv' failed with exit code 1;
```
