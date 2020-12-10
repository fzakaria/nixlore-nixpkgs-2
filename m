From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-commenter: add darwin platform
Date: Thu, 10 Dec 2020 15:19:31 +0000
Message-ID: <106556.r549302358@nixpkgs.nixlore.dev>
In-Reply-To: <106556@nixpkgs.nixlore.dev>
References: <106556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106556#pullrequestreview-549302358
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Latest is 0.8.0. Do you want to try to update the package?

The new version uses Go modules, so you should use buildGoModule instead of buildGoPackage. Would you like to try that? There are plenty of examples in nixpkgs tree if you grep for buildGoModule.
