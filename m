From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Sat, 03 Apr 2021 20:30:27 +0000
Message-ID: <117545.r627484533@nixpkgs.nixlore.dev>
In-Reply-To: <117545@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#pullrequestreview-627484533
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `let version = ; in` thing is an issue of disagreement in Nixpkgs and the majority of people prefer declaring the version along with all other arguments and using `rec`. I too think it's more readable and it's an evaluation price worth paying so that it'd be easier for new contributors to find their way in Nixpkgs, thanks to readability. I will merge if it'll be changed.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
