From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CuboCore.packages: added
Date: Sat, 07 Aug 2021 09:59:07 +0000
Message-ID: <131825.r724808868@nixpkgs.nixlore.dev>
In-Reply-To: <131825@nixpkgs.nixlore.dev>
References: <131825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131825#pullrequestreview-724808868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please do not use libsForQt5 as inputs. It should always libsForQt5.callPackage be used and the libraries in the inputs.
