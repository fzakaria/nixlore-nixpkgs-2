From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add NixOS option for ModemManager FCC unlock
Date: Thu, 18 Nov 2021 14:23:14 +0000
Message-ID: <146486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The not yet packaged ModemManager 1.18.4 will no longer run FCC unlock procedures, breaking the WWAN module in some laptops. Once 1.18.4 is out, the procedure will need to be explicitly enabled by each user, under their own responsibility. We should probably add an option to make that more convenient.
https://sigquit.wordpress.com/2021/11/18/fcc-unlock-procedure-updates-in-modemmanager-1-18-4/

cc @NixOS/freedesktop @maxeaubrey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146486
