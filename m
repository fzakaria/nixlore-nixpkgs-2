From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: fix on darwin
Date: Fri, 24 Jul 2020 15:06:57 +0000
Message-ID: <93769.c663585206@nixpkgs.nixlore.dev>
In-Reply-To: <93769@nixpkgs.nixlore.dev>
References: <93769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93769#issuecomment-663585206
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you instead replace go-piv with https://github.com/go-piv/piv-go/commit/80327675dc86ebe3c494f9cd6fe5dee3eec5bf4c (latest iteration of the PR? That should remove all sort of darwin-conditional code.
