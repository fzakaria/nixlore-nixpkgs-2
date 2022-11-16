From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blesh: init module
Date: Wed, 16 Nov 2022 10:57:03 +0000
Message-ID: <201345.c1316806044@nixpkgs.nixlore.dev>
In-Reply-To: <201345@nixpkgs.nixlore.dev>
References: <201345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201345#issuecomment-1316806044
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can take the same approach I took at the home-manager module.
> I mean adding `--rcfile=/path/to/rcfile` argument to `source ble.sh`.

The problem I see with that approach on a operating system level, is that if you specify `--rcfile`, blesh doesn't source the user's blerc. This means that on a multi-user-system, all users would have to settle with the same blerc, without any way of specifying config for individual users anymore. Please correct me if I'm in the wrong
