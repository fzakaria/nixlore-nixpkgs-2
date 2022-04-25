From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update browserpass from 3.0.6 to 3.0.10
Date: Mon, 25 Apr 2022 09:25:41 +0000
Message-ID: <170128.c1108316672@nixpkgs.nixlore.dev>
In-Reply-To: <170128@nixpkgs.nixlore.dev>
References: <170128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170128#issuecomment-1108316672
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @lourkeur , `CGO_ENABLED = 0` does not make sense, because it has already been added in the project’s `Makefile` in version `3.0.9`. So no need to duplicate that information. Let’s rely on the `Makefile` fully. I have pushed to remove that.
