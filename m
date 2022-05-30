From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Mon, 30 May 2022 10:40:39 +0000
Message-ID: <173671.c1140997192@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#issuecomment-1140997192
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi since the release should be today, would you be okay with merging as-is?
We can still backport the last couple 100 broken markers imo since it doesn't break anything that worked before (that's the whole point of it).
If so, I could start a Hydra eval and hopefully release with these changes on the channel.

About automation: if anyone wants to add something, please do so in https://github.com/NixOS/release-wiki/issues/4. This way the discussion can outlive this PR.
