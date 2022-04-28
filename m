From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: init at 1.6.4
Date: Thu, 28 Apr 2022 09:47:35 +0000
Message-ID: <167727.r956149802@nixpkgs.nixlore.dev>
In-Reply-To: <167727@nixpkgs.nixlore.dev>
References: <167727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167727#pullrequestreview-956149802
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let some nits in `openimajgrabber` package.

Couple of other things:
* please use `init at` instead of `init @` in the commit message
* is it really necessary to introduce `copyDesktopIcons` and `makeDesktopIcon` - seems like a lot of unnecessary scaffolding for such small functionality
