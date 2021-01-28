From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] chromium,google-chrome: Mark as insecure
Date: Thu, 28 Jan 2021 13:01:16 +0000
Message-ID: <110953.c769036815@nixpkgs.nixlore.dev>
In-Reply-To: <110953@nixpkgs.nixlore.dev>
References: <110953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110953#issuecomment-769036815
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we really need to go through every package and say how it's vulnerable?

No, definitely not, but as I stated in the commit message I consider web browsers a special high-risk case (and some users might forget to update their channel, etc.). An alternative would be if we could properly mark the EOL channels or every package in them as potentially insecure.

Anyway, as I recall it we used to backport fixes for major vulnerabilities for a bit longer than one month but if #110943 was closed then we can close this PR too.
