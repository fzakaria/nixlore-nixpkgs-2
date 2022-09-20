From: "0x715C" <0x715C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce segfaults when opening a file or folder
Date: Tue, 20 Sep 2022 12:55:34 +0000
Message-ID: <191563.c1252314528@nixpkgs.nixlore.dev>
In-Reply-To: <191563@nixpkgs.nixlore.dev>
References: <191563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191563#issuecomment-1252314528
X-GitHub-Login: 0x715C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tengkuizdihar Try this
```
treesitterpatch = pkgs.fetchurl {
	url = https://github.com/lapce/lapce/compare/v0.2.0...MinusGix:36c0eb5.diff;
	sha256 = "sha256-mvTrRzh/Pnys26Qj5BPglFX4A3HOy/CqhwpxVt7PyhA=";
};
cargoPatches = [ treesitterpatch ];
cargoHash = "sha256-4njr6W42DnBItmz6Yrmu5pCR13/Bfv10BxqgoP4JKS0=";
```
