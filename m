From: "mrbitt" <mrbitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aliza
Date: Thu, 10 Jun 2021 13:57:53 +0000
Message-ID: <126508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126508
X-GitHub-Login: mrbitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi , please update medical-applications Aliza --> default.nix
  
version = "1.98.57-2";
  src = fetchurl {
    # See https://www.aliza-dicom-viewer.com/download
    urls = [
	  "https://www.dropbox.com/s/py0w8kqg3xjvmac/aliza-1.98.57-2.x86_64.rpm"
    ];
    sha256 = "01qk2gadmc24pmfdnmpiz7vgfiqkvhznyq9rsr153frscg76gc9b";

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126508
