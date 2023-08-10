From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix macdeployqt would not find qmlimportscanner
Date: Thu, 10 Aug 2023 15:11:54 +0000
Message-ID: <248149.c1673415953@nixpkgs.nixlore.dev>
In-Reply-To: <248149@nixpkgs.nixlore.dev>
References: <248149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248149#issuecomment-1673415953
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed some tweaks. 

I have verified in another project that with all these tweaks, using `macdeploytool` produces valid MacOS app bundles that are usable in foreign installations (without Nix).
