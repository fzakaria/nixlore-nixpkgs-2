From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildBazelPackage: fix sandboxed builds on darwin
Date: Tue, 20 Sep 2022 04:05:25 +0000
Message-ID: <147649.c1251809102@nixpkgs.nixlore.dev>
In-Reply-To: <147649@nixpkgs.nixlore.dev>
References: <147649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147649#issuecomment-1251809102
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `bazel_6` is still affected but we can do that in a separate PR, it's not currently being used with `buildBazelPackage` by any derivation.
