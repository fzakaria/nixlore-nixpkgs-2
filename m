From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: fix switchTest
Date: Fri, 25 Feb 2022 21:07:09 +0000
Message-ID: <161859.c1051268181@nixpkgs.nixlore.dev>
In-Reply-To: <161859@nixpkgs.nixlore.dev>
References: <161859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161859#issuecomment-1051268181
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only removed the first occurrence of `assert_lacks(out, "the following new units were started:")` because that seemed to make the test succeed on my end, but clearly this is an imperfect workaround. Maybe the easiest is just to disable the logrotate service in the entire test?
