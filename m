From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-server
Date: Thu, 28 May 2020 13:40:44 +0000
Message-ID: <89110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89110
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
`code-server` lets one run a server, which serves the vscode UI from a browser. It is a bit different thant `vscode` in the same way as `vscodium`, in the way that it is debranded. I'd really like to use this, as vscodium currently seems to not work withe Microsoft Remote extensions (which is a shame - this would be a very powerful feature). 

I tried packing this, however the differences are big enough so that a modified version of [`vscodium.nix`](https://github.com/NixOS/nixpkgs/blob/91fce0fb2f4b79c6e4a3f4ea129c4e665197cd35/pkgs/applications/editors/vscode/vscodium.nix) was not sufficient to make the build succeed. Probably somebody with more experience on packaging node/electron stuff in Nix will be able to get this working fast.

For the sake of completeness my failed attempt at packaging this can be found here: https://github.com/wucke13/nixpkgs/blob/code-server/pkgs/applications/editors/vscode/code-server.nix

**Metadata**

* homepage URL: https://github.com/cdr/code-server
* source URL: https://github.com/cdr/code-server
* license: mit
* platforms: linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89110
