From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycfmodel: 0.13.0 -> 0.16.0
Date: Fri, 18 Feb 2022 08:04:36 +0000
Message-ID: <158061.c1044104648@nixpkgs.nixlore.dev>
In-Reply-To: <158061@nixpkgs.nixlore.dev>
References: <158061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158061#issuecomment-1044104648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pycfmodel>=0.13.0` breaks a lot of [tests](https://github.com/Skyscanner/cfripper/pull/203) of `cfripper`. Would be best to wait for a new `cfripper` release.

Edit: ...or override it.
