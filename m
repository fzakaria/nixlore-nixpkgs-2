From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Fri, 07 Apr 2023 00:17:03 +0000
Message-ID: <225051.c1499784062@nixpkgs.nixlore.dev>
In-Reply-To: <225051@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#issuecomment-1499784062
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I drop change to the the release note?
> 
> I place them there just because the new release note hasn't come out yet.

Fine to leave them there for now, can be moved once the new release note is created after branch off.

> Would it be okay to just remove those `mod*Phase` attributes? We alredy have `overrideModAttrs`, which itself will also become a syntax sugar after this chage. Exposing those `mod*Phase` would be confusing.

Maybe, have to give it some thought first.
___

Also, I'd appreciate it if you would revert all of the unrelated formatting changes, it makes the diff much harder to review.
