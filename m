From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 09:57:56 +0000
Message-ID: <171929.c1120178903@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120178903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that EME is just not supported on aarch64 on Linux, and that's why setting the option at all fails for you.

https://github.com/mozilla/gecko-dev/blob/master/toolkit/moz.configure#L767-L778

https://github.com/mozilla/gecko-dev/blob/master/toolkit/moz.configure#L795
