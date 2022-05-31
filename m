From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Tue, 31 May 2022 17:07:32 +0000
Message-ID: <175510.c1142395692@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1142395692
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I may be able to get around this by crafting a custom build phase and just calling `sip-build`, and `sip-install` which is the official build process:
https://www.riverbankcomputing.com/static/Docs/PyQt6/installation.html#building-and-installing-from-source
