From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: unpin go1.18
Date: Tue, 24 Oct 2023 09:44:06 +0000
Message-ID: <250517.c1776875420@nixpkgs.nixlore.dev>
In-Reply-To: <250517@nixpkgs.nixlore.dev>
References: <250517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250517#issuecomment-1776875420
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really sorry. I did not realize that.
Maybe we could do a version bump(7.48.1, built with go1.20), since go1.18 has been dropped. Additionally, we could do the following things:

* Add comments for the go version used
* Add a version test
