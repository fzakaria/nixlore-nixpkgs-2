From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rl-2311: Add placeholder entries
Date: Tue, 23 May 2023 05:03:05 +0000
Message-ID: <233546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233546
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes manual-combined validation.

@RaitoBezarius

###### Description of changes

Previously: https://github.com/NixOS/nixpkgs/commit/953b5d19bca4d4ddfaef5625cca277c47b39f5e7
```
$ nix-build nixos/release.nix -A manual.x86_64-linux
these 2 derivations will be built:
  /nix/store/fzliyhs6x4fiw0n175jcjc65176wn8qb-nixos-manual-combined.drv
  /nix/store/r53rqjz4kg7ibpppzcf9b5yyrcybscsz-nixos-manual-html.drv
building '/nix/store/fzliyhs6x4fiw0n175jcjc65176wn8qb-nixos-manual-combined.drv'...

/nix/store/8yxzpb03bz9i8ybsmpi4j0cw9sygbary-nixos-manual-combined/manual-combined.xml:347525: element para: Relax-NG validity error : Did not expect element para there
347521  </varlistentry>
347522  </variablelist></appendix><appendix xml:id="ch-release-notes">
347523  <title>Release Notes</title><para>
347524   This section lists the release notes for each stable version of NixOS and current unstable revision.
347525  </para><section xml:id="sec-release-23.11">
347526  <title>Release 23.11 (“Tapir”, 2023.11/??)</title><section xml:id="sec-release-23.11-highlights">
347527  <title>Highlights</title></section><section xml:id="sec-release-23.11-new-services">

/nix/store/8yxzpb03bz9i8ybsmpi4j0cw9sygbary-nixos-manual-combined/manual-combined.xml:347526: element section: Relax-NG validity error : Did not expect element section there
347522  </variablelist></appendix><appendix xml:id="ch-release-notes">
347523  <title>Release Notes</title><para>
347524   This section lists the release notes for each stable version of NixOS and current unstable revision.
347525  </para><section xml:id="sec-release-23.11">
347526  <title>Release 23.11 (“Tapir”, 2023.11/??)</title><section xml:id="sec-release-23.11-highlights">
347527  <title>Highlights</title></section><section xml:id="sec-release-23.11-new-services">
347528  <title>New Services</title></section><section xml:id="sec-release-23.11-incompatibilities">

/nix/store/8yxzpb03bz9i8ybsmpi4j0cw9sygbary-nixos-manual-combined/manual-combined.xml:347526: element section: Relax-NG validity error : Element appendix has extra content: section
347522  </variablelist></appendix><appendix xml:id="ch-release-notes">
347523  <title>Release Notes</title><para>
347524   This section lists the release notes for each stable version of NixOS and current unstable revision.
347525  </para><section xml:id="sec-release-23.11">
347526  <title>Release 23.11 (“Tapir”, 2023.11/??)</title><section xml:id="sec-release-23.11-highlights">
347527  <title>Highlights</title></section><section xml:id="sec-release-23.11-new-services">
347528  <title>New Services</title></section><section xml:id="sec-release-23.11-incompatibilities">

/nix/store/8yxzpb03bz9i8ybsmpi4j0cw9sygbary-nixos-manual-combined/manual-combined.xml:2: element title: Relax-NG validity error : Did not expect element title there
     1  <?xml version="1.0" encoding="UTF-8"?>
     2  <book xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="book-nixos-manual" version="5.0">  <title>NixOS Manual</title>  <subtitle>Version 23.11</subtitle>  <preface xml:id="preface">
     3  <title>Preface</title><para>
     4   This manual describes how to install, use and extend NixOS, a Linux distribution based on the purely functional package management system <link xlink:href="https://nixos.org/nix">Nix</link>, that is composed using modules and packages defined in the <link xlink:href="https://nixos.org/nixpkgs">Nixpkgs</link> project.
     5  </para><para>
     6   Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the <link xlink:href="https://nixos.org/nix/manual">Nix manual</link> and the <link xlink:href="https://nixos.org/nixpkgs/manual">Nixpkgs manual</link>.
     7  </para><para>

/nix/store/8yxzpb03bz9i8ybsmpi4j0cw9sygbary-nixos-manual-combined/manual-combined.xml:2: element preface: Relax-NG validity error : Element book has extra content: preface
     1  <?xml version="1.0" encoding="UTF-8"?>
     2  <book xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="book-nixos-manual" version="5.0">  <title>NixOS Manual</title>  <subtitle>Version 23.11</subtitle>  <preface xml:id="preface">
     3  <title>Preface</title><para>
     4   This manual describes how to install, use and extend NixOS, a Linux distribution based on the purely functional package management system <link xlink:href="https://nixos.org/nix">Nix</link>, that is composed using modules and packages defined in the <link xlink:href="https://nixos.org/nixpkgs">Nixpkgs</link> project.
     5  </para><para>
     6   Additional information regarding the Nix package manager and the Nixpkgs project can be found in respectively the <link xlink:href="https://nixos.org/nix/manual">Nix manual</link> and the <link xlink:href="https://nixos.org/nixpkgs/manual">Nixpkgs manual</link>.
     7  </para><para>

/nix/store/8yxzpb03bz9i8ybsmpi4j0cw9sygbary-nixos-manual-combined/manual-combined.xml fails to validate
```
###### Things done

- [x] `nix-build nixos/release.nix -A manual.x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233546
base-commit: cab4887d015ea707e0bd1f479c83599a0111e899
