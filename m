From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: disable flaky test
Date: Wed, 18 Jan 2023 15:16:33 +0000
Message-ID: <211412.c1387238026@nixpkgs.nixlore.dev>
In-Reply-To: <211412@nixpkgs.nixlore.dev>
References: <211412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211412#issuecomment-1387238026
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a typo in the commit message that will confuse ofborg and not find the attribute to build.

I think it should be `aws-sdk-cpp`, according to nix's `flake.nix`.
