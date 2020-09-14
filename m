From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Mon, 14 Sep 2020 17:32:24 +0000
Message-ID: <97658.c692203366@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-692203366
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding 246.5: Turns out https://github.com/systemd/systemd/pull/17009/commits/6e65df89c348242dbd10036abc7dd5e8181cf733 was /not/ backported, which means `246.4 -> 246.5` should be simple.

I'll file a PR shortly.
