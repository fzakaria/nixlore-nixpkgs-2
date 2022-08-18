From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.twisted: fix sandboxed build on Darwin
Date: Thu, 18 Aug 2022 23:27:16 +0000
Message-ID: <187351.c1220074170@nixpkgs.nixlore.dev>
In-Reply-To: <187351@nixpkgs.nixlore.dev>
References: <187351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187351#issuecomment-1220074170
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on Darwin x86_64, sandbox enabled.

But this [should target `staging`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).
