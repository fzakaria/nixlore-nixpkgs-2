From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Tue, 29 Nov 2022 00:15:04 +0000
Message-ID: <201859.c1329910089@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1329910089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, noooo! Darwin requires python 2.7 to bootstrap/!?!? 

---

Also nodePackages is not fully evaluated and node2nix uses python2 in generated files.
