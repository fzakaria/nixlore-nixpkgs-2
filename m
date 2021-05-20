From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: Add postInstall option
Date: Thu, 20 May 2021 22:59:45 +0000
Message-ID: <123469.c845535846@nixpkgs.nixlore.dev>
In-Reply-To: <123469@nixpkgs.nixlore.dev>
References: <123469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123469#issuecomment-845535846
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't think I know any other packages that expose a `postInstall` hook in this way. If there are let me know and I'll have a look at them, otherwise this approach seems a bit at odds with how things are done in the rest of nixpkgs.

If we don't have structured options, it might be better to expose the `quartus` package as `quartus-unwrapped` or something, so that it's easier to override in different ways. I'll have a look this weekend.
