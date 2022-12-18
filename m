From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 2.2.2 -> 2.2.3
Date: Sun, 18 Dec 2022 14:25:28 +0000
Message-ID: <206697.r1222035663@nixpkgs.nixlore.dev>
In-Reply-To: <206697@nixpkgs.nixlore.dev>
References: <206697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206697#pullrequestreview-1222035663
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please include 

```nix
meta = ... {
   changelog = "https://github.com/thesofproject/sof-bin/releases/tag/v${version}";
   sourceProvenance = with sourceTypes; [ binaryNativeCode ];
};
```
