From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 12.12.1 -> 13.2.0
Date: Sun, 27 Feb 2022 08:06:27 +0000
Message-ID: <161893.c1053332930@nixpkgs.nixlore.dev>
In-Reply-To: <161893@nixpkgs.nixlore.dev>
References: <161893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161893#issuecomment-1053332930
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not automatically update the `trilinos` package. At the moment it is only used by `xyce` and its parallel version `xyce-parallel` which require the specific version `12.12.1` of `trilinos`, see https://xyce.sandia.gov/documentation-tutorials/building-guide/.

When a new version of `xyce` will be released, I will follow and adjust the required version of `trilinos` as well. If somebody needs a newer version or extra features from `trilinos` we should make a separate `trilinos` package.

Please disable automatic updates for this package.
