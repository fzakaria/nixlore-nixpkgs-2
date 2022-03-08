From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyprecice: Remove import check
Date: Tue, 08 Mar 2022 13:13:26 +0000
Message-ID: <162659.c1061762955@nixpkgs.nixlore.dev>
In-Reply-To: <162659@nixpkgs.nixlore.dev>
References: <162659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162659#issuecomment-1061762955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/162560#discussion_r821648313

This basically does ``python -c "import XXXXX"`` which is the bare minimum to make sure a python package does work and shouldn't be just removed without a good reason.
