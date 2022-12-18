From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R,rPackages: R 4.2.1 -> 4.2.2
Date: Sun, 18 Dec 2022 19:56:11 +0000
Message-ID: <206157.c1356863958@nixpkgs.nixlore.dev>
In-Reply-To: <206157@nixpkgs.nixlore.dev>
References: <206157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206157#issuecomment-1356863958
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo -- I don't know what platform you ran nixpkgs-review on but it now looks like python310Packages.cnvkit is building fine on Linux and has a broken dependency on Darwin, in which case this should be ready to merge?
