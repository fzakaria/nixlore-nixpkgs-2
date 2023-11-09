From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libossp-uuid: Fix build error on pkgsCross.mingw32
Date: Thu, 09 Nov 2023 14:20:56 +0000
Message-ID: <260806.r1722659006@nixpkgs.nixlore.dev>
In-Reply-To: <260806@nixpkgs.nixlore.dev>
References: <260806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260806#pullrequestreview-1722659006
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `pkgsCross.mingw32.libossp_uuid` builds successfully on x86_64-linux
- [x] patch looks sensible

I think this PR should target staging, since it rebuilds a lot of packages ([howto switch](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)).
