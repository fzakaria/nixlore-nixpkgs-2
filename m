From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: Accept hardcoded /tmp
Date: Wed, 09 Sep 2020 17:42:22 +0000
Message-ID: <97519.c689715768@nixpkgs.nixlore.dev>
In-Reply-To: <97519@nixpkgs.nixlore.dev>
References: <97519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97519#issuecomment-689715768
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the more proper fix would be to patch usages of /tmp to point to $TMPDIR
