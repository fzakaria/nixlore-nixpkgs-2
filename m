From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow rpfilter spoofing on the trusted interfaces
Date: Thu, 01 Dec 2022 11:04:38 +0000
Message-ID: <203906.patch.3012994ac234@nixpkgs.nixlore.dev>
In-Reply-To: <203906@nixpkgs.nixlore.dev>
References: <203906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203906/commits/3012994ac234bf0ded383f890a9562319b3b48cd
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If an interface is trusted, we should allow it to spoof reverse path too, if needed.

Signed-off-by: Vladimir Pouzanov <farcaller@gmail.com>
---
[nixlore: this commit changes 32857 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/3012994ac234bf0ded383f890a9562319b3b48cd.patch
