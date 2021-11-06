From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_17: enable on x86_64-darwin
Date: Sat, 06 Nov 2021 19:57:00 +0000
Message-ID: <144644.c962502222@nixpkgs.nixlore.dev>
In-Reply-To: <144644@nixpkgs.nixlore.dev>
References: <144644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144644#issuecomment-962502222
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK: the "non-portable module changes" part is the reason we can't just go buildGoModule = buildGo117Module immediately, but is independent from the 10.13 SDK concerns. So I think this PR should remove the SDK 10.13 remark from that comment but otherwise leave it untouched.

That doesn't mean we can enable `buildGo117Module` though, right? :) 
Anyway, I'll take care of that in the Grafana update PR.
