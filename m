From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Except from https://tip.golang.org/doc/go1.17
Date: Thu, 04 Nov 2021 22:35:44 +0000
Message-ID: <144667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144667
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except from https://tip.golang.org/doc/go1.17


> vendor contents
>
> If the main module specifies go 1.17 or higher, go mod vendor now annotates vendor/modules.txt with the go version indicated by each vendored module in its own go.mod file. The annotated version is used when building the module's packages from vendored source code. 
If the main module specifies go 1.17 or higher, go mod vendor now omits go.mod and go.sum files for vendored dependencies, which can otherwise interfere with the ability of the go command to identify the correct module root when invoked within the vendor tree. 

This may change the hashes of vendorSha256 in existing packages that are using buildGoModule.

_Originally posted by @kalbasit in https://github.com/NixOS/nixpkgs/pull/127519#issuecomment-864726365_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144667
