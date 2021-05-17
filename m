From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Mon, 17 May 2021 19:08:07 +0000
Message-ID: <123046.c842562436@nixpkgs.nixlore.dev>
In-Reply-To: <123046@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#issuecomment-842562436
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are people expected to use the old paperless?

I’ll use the paperless-ng one, but I can’t answer that for everyone.

> Are the modules interfaces similar?

They are similar, but not the same. E.g. `paperless-ng` has a `mediaDir` that `paperless` has not. The options that go in `extraConfig` are also a little different: E.g. `paperless` has `PAPERLESS_DISABLE_LOGIN` while `paperless-ng` has `PAPERLESS_AUTO_LOGIN_USERNAME`.
