From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.shapely: broken on darwin?
Date: Tue, 29 Dec 2020 00:52:43 +0000
Message-ID: <107842.c751908998@nixpkgs.nixlore.dev>
In-Reply-To: <107842@nixpkgs.nixlore.dev>
References: <107842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107842#issuecomment-751908998
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's possible that the regression is related to how [our shapely patches](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/shapely/library-paths.patch) interact with https://github.com/NixOS/nixpkgs/pull/98541.
