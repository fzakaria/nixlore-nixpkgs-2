From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackagesExtensions: override all Python package sets at once
Date: Sat, 24 Apr 2021 08:50:41 +0000
Message-ID: <91850.c826060031@nixpkgs.nixlore.dev>
In-Reply-To: <91850@nixpkgs.nixlore.dev>
References: <91850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91850#issuecomment-826060031
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On one hand, I'd rather not have yet another override mechanism but make an RFC about it instead.
> On the other hand, we already have so many override mechanisms, one more won't hurt ¯_(ツ)_/¯

Not just in mechanisms, but also in names! Overlays, extensions, overrides, ...

I picked this up again because now with flakes being able to override several times becomes even more important. As mentioned before, ideally we go through a RFC (e.g. https://github.com/NixOS/rfcs/pull/83) and unify things more, but I just don't find the time to work on that.
