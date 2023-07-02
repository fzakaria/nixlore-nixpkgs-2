From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.ruamel-yaml: 0.17.21 -> 0.17.32
Date: Sun, 02 Jul 2023 03:04:01 +0000
Message-ID: <238951.c1616319807@nixpkgs.nixlore.dev>
In-Reply-To: <238951@nixpkgs.nixlore.dev>
References: <238951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238951#issuecomment-1616319807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did ofborg rebuild the 500+ packages ? It break awscli2 and probably many more.

No. It likely only breaks awscli2 and other packages which overly strict pin dependencies on the patch level for no reason.
