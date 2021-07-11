From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support PDF output for PlantUML
Date: Sun, 11 Jul 2021 13:58:25 +0000
Message-ID: <129937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129937
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps too it’s worth considering (for future updates) configuring the plantuml derivation with the apache batik dependency so as to support the `-tpdf` option out of the box. 

_Originally posted by @ldeck in https://github.com/NixOS/nixpkgs/issues/101084#issuecomment-712375364_

Dependencies as of 1.2021.8:

- [ ] elk-full.jar
- [ ] avalon-framework-4.2.0.jar
- [ ] batik-all-1.7.jar
- [ ] commons-io-1.3.1.jar
- [ ] commons-logging-1.0.4.jar
- [ ] fop.jar
- [ ] xml-apis-ext-1.3.04.jar
- [ ] xmlgraphics-commons-1.4.jar
- [ ] jlatexmath-minimal-1.0.3.jar
- [ ] jlm_cyrillic.jar
- [ ] jlm_greek.jar
- [ ] vizjs.jar
- [ ] j2v8_linux_x86_64-3.1.6.jar
- [ ] j2v8_macosx_x86_64-3.1.6.jar
- [x] ditaa0_9.jar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129937
