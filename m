From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 6.0.0 -> 7.0.0
Date: Mon, 13 Feb 2023 21:53:56 +0000
Message-ID: <216225.c1428740909@nixpkgs.nixlore.dev>
In-Reply-To: <216225@nixpkgs.nixlore.dev>
References: <216225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216225#issuecomment-1428740909
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nvd.nist.gov/vuln/detail/CVE-2023-25193
> 
> We should presumably backport [harfbuzz/harfbuzz@85be877](https://github.com/harfbuzz/harfbuzz/commit/85be877925ddbf34f74a1229f3ca1716bb6170dc) for stable.

Regarding backporting just https://github.com/harfbuzz/harfbuzz/commit/85be877925ddbf34f74a1229f3ca1716bb6170dc: I tried applying just that commit as a patch, but it does not apply clean to harfbuzz 5.2.0

Edit: I tried https://github.com/harfbuzz/harfbuzz/commit/8708b9e081192786c027bb7f5f23d76dbe5c19e8 (which should be a better version of the first patch) - while it applies without errors, the resulting sources don't build anymore. So I guess the only option is to backport 7.0.0
