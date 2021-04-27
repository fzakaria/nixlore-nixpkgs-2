From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: fix windows compilation
Date: Tue, 27 Apr 2021 18:06:17 +0000
Message-ID: <120912.c827806051@nixpkgs.nixlore.dev>
In-Reply-To: <120912@nixpkgs.nixlore.dev>
References: <120912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120912#issuecomment-827806051
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I also split `name` into `pname` and `version`, because that's a thing we're doing now, right?

And I added myself as maintainer, because my understanding is packages aren't supposed to go maintainerless. I have almost no knowledge of opusfile though.

Also added `platforms.windows` as a valid platform, because it does compile to windows with this patch.
