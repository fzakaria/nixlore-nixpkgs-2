From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: fix with openssl 3
Date: Fri, 16 Sep 2022 15:03:35 +0000
Message-ID: <191494.c1249479270@nixpkgs.nixlore.dev>
In-Reply-To: <191494@nixpkgs.nixlore.dev>
References: <191494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191494#issuecomment-1249479270
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn’t know that such a builder exists, thanks! I reworked it to now use `applyPatches` instead and removed the lock file.
