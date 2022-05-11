From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 114: plantuml-1.2022.3: 1 advisory [6.1]
Date: Wed, 11 May 2022 09:35:01 +0000
Message-ID: <172517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172517
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=plantuml&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=plantuml+in%3Apath&type=Code)

* [ ] [CVE-2022-1231](https://nvd.nist.gov/vuln/detail/CVE-2022-1231) CVSSv3=6.1 (nixos-unstable)

## CVE details

### CVE-2022-1231

XSS via Embedded SVG in SVG Diagram Format in GitHub repository plantuml/plantuml prior to 1.2022.4. Stored XSS in the context of the diagram embedder. Depending on the actual context, this ranges from stealing secrets to account hijacking or even to code execution for example in desktop applications. Web based applications are the ones most affected. Since the SVG format allows clickable links in diagrams, it is commonly used in plugins for web based projects (like the Confluence plugin, etc. see https://plantuml.com/de/running).

-----
Scanned versions: nixos-unstable: f419dc5763c.

Cc @bjornfor
Cc @mogria

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172517
