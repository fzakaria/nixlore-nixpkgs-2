From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.7.0
Date: Tue, 17 May 2022 01:25:19 +0000
Message-ID: <173027.c1128300837@nixpkgs.nixlore.dev>
In-Reply-To: <173027@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027#issuecomment-1128300837
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I think we should skip the `check` phase altogether.
1. In this PR, we spent a lot of time in tests which will be a maintainance burden.
2. It makes no sense in packaging.
