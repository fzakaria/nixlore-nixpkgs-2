From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Wed, 22 Sep 2021 12:19:14 +0000
Message-ID: <124157.c924876369@nixpkgs.nixlore.dev>
In-Reply-To: <124157@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#issuecomment-924876369
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to see this backported to 21.05.
It blocks integration tests that use Haskell's `mongoDB` library. (yes, really)
See https://github.com/NorfairKing/sydtest/commit/fce7178b30ad0db997bdbb4603966373e855b5c0

Explanation of the mess here: https://github.com/NorfairKing/sydtest/commit/adda3fbe8a01854119c4e82ea02143cbeb887b97
