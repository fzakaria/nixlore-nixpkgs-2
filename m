From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Sun, 31 Oct 2021 09:03:48 +0000
Message-ID: <141056.r793682625@nixpkgs.nixlore.dev>
In-Reply-To: <141056@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#pullrequestreview-793682625
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @ajs124 everything looks good to me from a packaging point of view. In my testing it seemed to me like 91.2.0's JS_ExecuteScript has some problems with helper threads and locks or the migration guide is incomplete, I will be interested to see if 91.3.0 fixes anything next week.

Reviewed-by: lostnet <lostnet@users.noreply.github.com>
