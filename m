From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Sat, 08 Aug 2020 09:26:54 +0000
Message-ID: <93761.c670850216@nixpkgs.nixlore.dev>
In-Reply-To: <93761@nixpkgs.nixlore.dev>
References: <93761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93761#issuecomment-670850216
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, on the master side it was caused by this update with the switch to cmake, and on the staging side it is the cmake update (3.17.3 -> 3.18.0) in #93886. It can be worked around with `-Daudacity_use_pch=OFF`.
