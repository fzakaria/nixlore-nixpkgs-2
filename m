From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/licenses: Business Source License 1.1 is redistributable
Date: Mon, 22 May 2023 08:45:07 +0000
Message-ID: <233050.c1556799335@nixpkgs.nixlore.dev>
In-Reply-To: <233050@nixpkgs.nixlore.dev>
References: <233050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233050#issuecomment-1556799335
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In practice I don't think the change date mechanism is meaningful, and trying to represent it in Nixpkgs is likely to result in more inaccurate license info. The change date tends to be frequently bumped, so unless we don't upgrade in Nixpkgs, or upstream stops releasing (or forgets to update its change date), the version we package in Nixpkgs will never be available under the fallback license. I don't think people are going to remember to check the new change date every time they update a package, so I'd expect change dates recorded in Nixpkgs to quickly become incorrect.

Hmm, I might be misunderstanding this but isn't the Change Date some "target limit date"? If you release a version 1, and something happens where you release version 2, 3, 4, 5, 6, after the 4th anniversary of version 1, all versions gets fallback license?

If it's not the case, I definitely agree with you then.
