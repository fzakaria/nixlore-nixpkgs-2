From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Mon, 20 Mar 2023 10:40:54 +0000
Message-ID: <222118.r1348244662@nixpkgs.nixlore.dev>
In-Reply-To: <222118@nixpkgs.nixlore.dev>
References: <222118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222118#pullrequestreview-1348244662
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code wise looks good (did not test yet), but please squash your commits.

In this case I think the best way would be to have 3 commits:
```
osu-lazer: 2023.301.0 -> 2023.305.0
osu-lazer-bin: 2023.301.0 -> 2023.305.0
osu-lazer-bin: adding support for darwin systems
```
