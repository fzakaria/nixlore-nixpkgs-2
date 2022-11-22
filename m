From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Tue, 22 Nov 2022 12:26:59 +0000
Message-ID: <167234.c1323595110@nixpkgs.nixlore.dev>
In-Reply-To: <167234@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#issuecomment-1323595110
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line is causing issues on darwin (which then breaks the rest of the tests with a different error)

https://github.com/gramps-project/gramps/blob/v5.1.5/gramps/gen/utils/grampslocale.py#L529

`AttributeError: module 'locale' has no attribute 'textdomain'`

I've not found any existing mentions of the issue in their bug tracker
