From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: drop enca dependency, not supported anymore
Date: Wed, 09 Jun 2021 16:55:20 +0000
Message-ID: <123915.c857867353@nixpkgs.nixlore.dev>
In-Reply-To: <123915@nixpkgs.nixlore.dev>
References: <123915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123915#issuecomment-857867353
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enca isn't used anymore by libass according to the changelog, so it's better to remove it completely.

Enca support was dropped in 0.13.0: https://github.com/libass/libass/blob/6fc9855dac44699242ded580040838da032c3a9d/Changelog#L184
