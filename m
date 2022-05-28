From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: HTML <kbd> Tag not supported
Date: Sat, 28 May 2022 13:11:16 +0000
Message-ID: <175126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175126
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the kbd tag, the build fails.
```
building '/nix/store/kxyar8dmgwklqwlsya4a9q3xh265zr5h-nixos-manual-combined.drv'...

manual-combined.xml:133: element para: Relax-NG validity error : Did not expect element para there
   129            pick a different drive in that menu.
   130          </para>
   131        </listitem>
   132        <listitem>
   133          <para>
   134            Shortly after selecting the appropriate boot drive, you should
   135            be presented with a menu with different Installer options.

manual-combined.xml:133: element para: Relax-NG validity error : Expecting element example, got para
   129            pick a different drive in that menu.
   130          </para>
   131        </listitem>
   132        <listitem>
   133          <para>
   134            Shortly after selecting the appropriate boot drive, you should
   135            be presented with a menu with different Installer options.

manual-combined.xml:133: element para: Relax-NG validity error : Expecting element bridgehead, got para
   129            pick a different drive in that menu.
   130          </para>
   131        </listitem>
   132        <listitem>
   133          <para>
   134            Shortly after selecting the appropriate boot drive, you should
   135            be presented with a menu with different Installer options.

manual-combined.xml:106: element orderedlist: Relax-NG validity error : Did not expect element orderedlist there
   102      <para>
   103        To begin the installation, you have to boot your computer from the
   104        install drive.
   105      </para>
   106      <orderedlist numeration="arabic">
   107        <listitem>
   108          <para>

manual-combined.xml:106: element orderedlist: Relax-NG validity error : Element section has extra content: orderedlist
   102      <para>
   103        To begin the installation, you have to boot your computer from the
   104        install drive.
   105      </para>
   106      <orderedlist numeration="arabic">
   107        <listitem>
   108          <para>

manual-combined.xml fails to validate
error: builder for '/nix/store/kxyar8dmgwklqwlsya4a9q3xh265zr5h-nixos-manual-combined.drv' failed with exit code 3;
       last 10 log lines:
       > manual-combined.xml:106: element orderedlist: Relax-NG validity error : Element section has extra content: orderedlist
       >    102       <para>
       >    103            To begin the installation, you have to boot your computer from the
       >    104              install drive.
       >    105        </para>
       >    106         <orderedlist numeration="arabic">
       >    107         <listitem>
       >    108                <para>
       >
       > manual-combined.xml fails to validate
       For full logs, run 'nix log /nix/store/kxyar8dmgwklqwlsya4a9q3xh265zr5h-nixos-manual-combined.drv'.
error: 1 dependencies of derivation '/nix/store/hqddghgvkndn4cr9ic1ks925cs0qyhw0-nixos-manual-html.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:

`Press `F12``

> Press `F12`

### Expected behavior

Support like on GitHub or StackOverflow.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175126
