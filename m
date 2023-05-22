From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/licenses: Business Source License 1.1 is redistributable
Date: Mon, 22 May 2023 11:00:17 +0000
Message-ID: <233050.c1557009587@nixpkgs.nixlore.dev>
In-Reply-To: <233050@nixpkgs.nixlore.dev>
References: <233050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233050#issuecomment-1557009587
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I might be misunderstanding this but isn't the Change Date some "target limit date"? If you release a version 1, and something happens where you release version 2, 3, 4, 5, 6, after the 4th anniversary of version 1, all versions gets fallback license?
> The way it usually works is that upstream will pick some duration, like 3 years, and then each release will have a change date attached that's 3 years from when that release is made. So if v1 comes out in 2023, and v2 comes out in 2024, you could use v1 under the fallback license from 2026, and v2 from 2027. So if you're keeping up to date, the fallback license is irrelevant. It's only useful if upstream dies, or if you want to run an old version. Does that answer your question?

Yes, works for me, so I guess, let's not do it.

Could I get you to approve this PR which is only about making BSL11 redistributable?
