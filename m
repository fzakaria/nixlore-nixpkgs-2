From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Mon, 16 Aug 2021 08:35:19 +0000
Message-ID: <133166.c899328554@nixpkgs.nixlore.dev>
In-Reply-To: <133166@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#issuecomment-899328554
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing a similar problem with https://github.com/NixOS/nixpkgs/pull/126289.
Basically `security.wrappers` defaults to create files with `root:nogroup` or `nobody:something` ownership and consequently many NixOS modules are potentially unsafe. What should I do with these: create new ad-hoc groups for each module or use `root` when unspecified?
