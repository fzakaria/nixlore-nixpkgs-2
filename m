From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-genkfs: init at 1.3.2
Date: Tue, 17 Nov 2020 18:27:56 +0000
Message-ID: <99283.c729117645@nixpkgs.nixlore.dev>
In-Reply-To: <99283@nixpkgs.nixlore.dev>
References: <99283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99283#issuecomment-729117645
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with:

```
builder for '/nix/store/2c6wwckmx7qkwsi4v37firh0rnbpfw8h-genkfs-1.3.2.drv' failed with exit code 2; last 10 log lines:
  Scanning dependencies of target genkfs
  Scanning dependencies of target man
  [ 50%] Building C object CMakeFiles/genkfs.dir/main.c.o
  a2x: WARNING: --destination-dir option is only applicable to HTML based outputs
  [100%] Linking C executable genkfs
  [100%] Built target genkfs
  a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/dm7a9x955m7lbxzx52s2fq0j57kal39c-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/build/source/build/genkfs.1.xml" returned non-zero exit status 5
  make[2]: *** [CMakeFiles/man.dir/build.make:76: man] Error 1
  make[1]: *** [CMakeFiles/Makefile2:97: CMakeFiles/man.dir/all] Error 2
  make: *** [Makefile:149: all] Error 2
```
