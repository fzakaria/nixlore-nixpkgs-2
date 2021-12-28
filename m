From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: add passthru.fetch-deps
Date: Tue, 28 Dec 2021 05:11:56 +0000
Message-ID: <150587.c1001873126@nixpkgs.nixlore.dev>
In-Reply-To: <150587@nixpkgs.nixlore.dev>
References: <150587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150587#issuecomment-1001873126
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break custom `passthru`'s of derivations. See the failing tests on [this PR](https://github.com/NixOS/nixpkgs/pull/148541). 
https://github.com/NixOS/nixpkgs/runs/4647348126?check_suite_focus=true
