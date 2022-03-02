From: "hmac" <hmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CodeQl can not execute java tool
Date: Wed, 02 Mar 2022 04:24:33 +0000
Message-ID: <160981.c1056177967@nixpkgs.nixlore.dev>
In-Reply-To: <160981@nixpkgs.nixlore.dev>
References: <160981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160981#issuecomment-1056177967
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this in a codespace (I don't have a linux box to hand) and failed to reproduce it.

`codeql database create --language=javascript --overwrite  --source-root repos/vulnerable_js_app/ javascript-database` works fine, and I also have a `java` executable in `/nix/store/n4az7b05d28d1612d76lppjz77iylc67-codeql-2.8.0/codeql/tools/linux64/java/bin/`:
```
$ ls /nix/store/n4az7b05d28d1612d76lppjz77iylc67-codeql-2.8.0/codeql/tools/linux64/java/bin
java  javac  keytool  rmiregistry  serialver
```

System details:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-1069-azure, Ubuntu, 20.04.4 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(codespace): `"nixpkgs"`
 - nixpkgs: `/home/codespace/.nix-defexpr/channels/nixpkgs`
```
