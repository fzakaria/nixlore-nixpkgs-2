From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Sun, 09 May 2021 21:04:00 +0000
Message-ID: <121536.c835889080@nixpkgs.nixlore.dev>
In-Reply-To: <121536@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#issuecomment-835889080
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think removing the deny(warnings) is a good idea, so I made a patch that does that to reduce build failures in the future.
