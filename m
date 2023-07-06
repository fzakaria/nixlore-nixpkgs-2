From: "meppu" <meppu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pods: 1.2.1 -> 1.2.2
Date: Thu, 06 Jul 2023 00:29:10 +0000
Message-ID: <235461.c1622730987@nixpkgs.nixlore.dev>
In-Reply-To: <235461@nixpkgs.nixlore.dev>
References: <235461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235461#issuecomment-1622730987
X-GitHub-Login: meppu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to notify that it fails to build this package from source. The issue is [here](https://github.com/marhkb/pods/issues/691). But basically looks like this package can't be compiled from source with rust `1.70.0` now.
