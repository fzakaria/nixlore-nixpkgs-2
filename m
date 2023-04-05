From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: abrowser
Date: Wed, 05 Apr 2023 18:07:36 +0000
Message-ID: <224849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224849
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Abrowser is Trisquel's version of Mozilla's popular web browser with the trademarked logos replaced. Replacing the trademarked logos gets rid of the trademark restriction that forbids selling the software, which would have effectively made it non-free software.
By default, Abrowser resets browser geometry and zoom level, as privacy features. If you wish to disable these features, you can do so by going to about:config and changing privacy.resistFingerprinting to False. 
By default Abrowser will not share nor ask to share your location, if you require this feature to be enabled, you can do so by going to about:config and changing geo.enabled to True.
"Abrowser, other that saner default settings to improve privacy, is pretty much Firefox and should provide a quite "neutral" browsing experience. IceCat [or Librewolf] on the other hand includes more aggressive freedom and privacy features".

**Metadata**

* homepage URL: https://trisquel.info/en/wiki/abrowser-help
* source URL: https://archive.trisquel.info/trisquel/pool/main/f/firefox/
* license: mpl20
* platforms: linux

The latest version number can be obtained with `curl -s 'https://archive.trisquel.info/trisquel/pool/main/f/firefox/?C=M;O=D' | grep build | cut -d+ -f3 | cut -d'_' -f2 | sort -rn | head -1`
The latest source archive can be downloaded with `wget https://archive.trisquel.info/trisquel/pool/main/f/firefox/$(curl -s 'https://archive.trisquel.info/trisquel/pool/main/f/firefox/?C=M;O=D' | grep firefox | grep trisquel | grep build | cut -d\" -f6 | head -1)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224849
