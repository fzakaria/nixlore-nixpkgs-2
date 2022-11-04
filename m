From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 5.2.0 -> 5.3.2
Date: Fri, 04 Nov 2022 08:12:09 +0000
Message-ID: <198016.c1303099630@nixpkgs.nixlore.dev>
In-Reply-To: <198016@nixpkgs.nixlore.dev>
References: <198016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198016#issuecomment-1303099630
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So then all `fetchAttrs` in `buildBazelPackage` using `bazel_5` should've been updated?
Also do they need to first be replaced with `lib.fakeHash` to force rebuilds? I remember testing `tensorflow` build on several platforms (fails on darwin due to other issues though).
And should `nixpkgs-review` be reporting those packages? Here again I tried it before and `jaxlib` wasn't listed
