From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupd: 1.7 -> 1.7.1
Date: Thu, 02 Sep 2021 09:12:32 +0000
Message-ID: <135855.r744815437@nixpkgs.nixlore.dev>
In-Reply-To: <135855@nixpkgs.nixlore.dev>
References: <135855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135855#pullrequestreview-744815437
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/jvirkki/dupd/compare/1.7...1.7.1 very small change on upstream.

Changlog looks good.

> - (Backport from 2.0-dev) Fix in include file.
> - (Backport from 2.0-dev) Use file with awk instead of -e option.
>
> These fix build and test run issues but there are no functionality changes from 1.7.

Builds, tested with `dupd scan --path $HOME; dupd report`, the result also looks good.

![](https://user-images.githubusercontent.com/20080233/131817434-ccfdea06-cbe3-46b8-88c8-cdddbce0eefa.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
