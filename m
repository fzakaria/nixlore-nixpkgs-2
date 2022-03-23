From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hoogleLocal: build database locally
Date: Wed, 23 Mar 2022 01:51:47 +0000
Message-ID: <165337.c1075825062@nixpkgs.nixlore.dev>
In-Reply-To: <165337@nixpkgs.nixlore.dev>
References: <165337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165337#issuecomment-1075825062
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is generally the type of thing I like to do in CI and then just download.

A compromise would be to enable allowSubstitutes again, this way it won‘t get built remotely if not available, but you can just download it from CI, when you have configured that as substituter?
