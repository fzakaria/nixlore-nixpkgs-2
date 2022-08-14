From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dodo: init at 2022-08-13
Date: Sun, 14 Aug 2022 06:35:01 +0000
Message-ID: <186415.c1214295786@nixpkgs.nixlore.dev>
In-Reply-To: <186415@nixpkgs.nixlore.dev>
References: <186415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186415#issuecomment-1214295786
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you need to wrap the executable with [prerequisites](https://github.com/akissinger/dodo#prerequisites), otherwise it won't work for if, for instance, notmuch is not installed.

I agree, at least for w3m. For notmuch not so much, because a user must configure it anyways, so they know that it must be installed. Not sure whether we should just "imply" it in this package.
