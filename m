From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: prefix number with underscore
Date: Tue, 18 Aug 2020 06:42:21 +0000
Message-ID: <95553.c675287428@nixpkgs.nixlore.dev>
In-Reply-To: <95553@nixpkgs.nixlore.dev>
References: <95553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95553#issuecomment-675287428
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how did you want to expose this? doing the evaluation on just `lib.maintainers` would mean evaluating all 1000+ entries any time you want to access a given maintainer. Something like `lib.maintainers._verifyNames`? Couldn't think of any good names
