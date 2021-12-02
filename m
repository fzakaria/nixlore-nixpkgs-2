From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit: 2.15.0 -> 2.16.0
Date: Thu, 02 Dec 2021 22:45:54 +0000
Message-ID: <148123.c985062667@nixpkgs.nixlore.dev>
In-Reply-To: <148123@nixpkgs.nixlore.dev>
References: <148123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148123#issuecomment-985062667
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes in particular: https://github.com/pre-commit/pre-commit/commit/e622f793c3de2276d6975358c7e35e9b890fbdfd#diff-0b529f245bb818d1b64af9b1703b9f645b7ac669aad9e20970c8d0b9515e7e3dR13-R20 make it so that a new `hook-tmpl` patch is necessary since `sys.executable` likely won't be the same python that contains the dependencies needed to run the `pre_commit` module (I think).
