From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: init at 0.8.0
Date: Tue, 30 Nov 2021 20:11:07 +0000
Message-ID: <147538.c982981534@nixpkgs.nixlore.dev>
In-Reply-To: <147538@nixpkgs.nixlore.dev>
References: <147538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147538#issuecomment-982981534
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added Ignite as a dependence which is now reasonable due to #147962 -- while it's technically optional a lot of MONAI modules can't be imported otherwise (updated imports check to reflect this).
