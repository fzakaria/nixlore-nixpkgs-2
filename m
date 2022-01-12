From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adguardhome service fails
Date: Wed, 12 Jan 2022 17:17:13 +0000
Message-ID: <154775.c1011274919@nixpkgs.nixlore.dev>
In-Reply-To: <154775@nixpkgs.nixlore.dev>
References: <154775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154775#issuecomment-1011274919
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's probably caused by my PR #152029. I probably should add a check on whether `service.adguardhome.settings = {}`.

I'll take care of it in approximately 1-2 hours.
