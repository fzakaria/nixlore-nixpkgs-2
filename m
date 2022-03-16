From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move out of firefox directory
Date: Wed, 16 Mar 2022 18:30:11 +0000
Message-ID: <160980.c1069428923@nixpkgs.nixlore.dev>
In-Reply-To: <160980@nixpkgs.nixlore.dev>
References: <160980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160980#issuecomment-1069428923
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you import `common` like thunderbird is doing it instead of reworking top-level?

Yes, I can do that.

I started out doing that but there was some code duplication. In particular, there would have to be an identical top-level newScope call in both places. So I wanted a way to reuse the scope, since I couldn't think of a reason they would be different.
