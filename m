From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia unable to find compatible target in system image
Date: Mon, 02 Jan 2023 01:45:48 +0000
Message-ID: <208700.c1368601876@nixpkgs.nixlore.dev>
In-Reply-To: <208700@nixpkgs.nixlore.dev>
References: <208700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208700#issuecomment-1368601876
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed in https://github.com/NixOS/nixpkgs/pull/206327/commits/0fdda5326fc72e25aa69a706ea73db2574c3cfd9, would you like to test it on the nixos-unstable channel, and we can backport the fix if that's the case.
