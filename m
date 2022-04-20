From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.brisk-reconciler: init unstable-2020-12-02
Date: Wed, 20 Apr 2022 04:50:55 +0000
Message-ID: <169356.c1103469008@nixpkgs.nixlore.dev>
In-Reply-To: <169356@nixpkgs.nixlore.dev>
References: <169356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169356#issuecomment-1103469008
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should not be propagated. The best situation would be to package separately the ppx (that would propagate `ppxlib`) and the `brisk_reconciler` library that might not even depend on `ppxlib`.
