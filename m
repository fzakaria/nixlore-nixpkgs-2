From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Mon, 18 Sep 2023 11:11:34 +0000
Message-ID: <254798.c1723197212@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1723197212
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @delroth do you recommend moving FluffyChat from stable -> a git commit temporarily?
> 
> By the way, flutter itself seems to have a bad vendored version. Need to push out 3.13.4.

If cherry-picking the patch is an option it's probably less invasive, if upstream is planning a release in the next 2-3 days I think I wouldn't mind waiting too. If neither of these options apply (or if you don't mind bumping twice in rapid succession if upstream pushes a new release) going to an unstable version SGTM.
