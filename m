From: "samsky72" <samsky72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add nvngx.dll and _nvngx.dll to Nvidia proprietary driver package
Date: Mon, 13 Jun 2022 15:30:51 +0000
Message-ID: <177533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177533
X-GitHub-Login: samsky72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, may be wrong packaging request, but is it possible to add nvngx.dll  and _nvngx.dll to proprietary Nvidia driver installation? These dll's is provided by Nvidia  in NVIDIA Linux Driver package for wine support.
These dll's required to enable Nvidia DLSS technology, without it Proton ignore DLSS (i.e DLSS settings just grey).

Please find related discussion on SteamOS gitlab.
https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/issues/71

Just in case, on arch based systems these dlls located by /usr/lib/nvidia/wine/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177533
