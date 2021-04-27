From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rt: 4.4.4 -> 5.0.1
Date: Tue, 27 Apr 2021 20:01:40 +0000
Message-ID: <120926.c827891272@nixpkgs.nixlore.dev>
In-Reply-To: <120926@nixpkgs.nixlore.dev>
References: <120926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120926#issuecomment-827891272
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm quite skeptical about these patches you've applied, they don't seem to be relevant to NixOS as a whole. What's up?

`dont-check-users_groups.patch` is needed for that script to work, most of the others can probably be dropped. Although I'm not sure why you'd want your rt to advertise it's version number on the login page or in every e-mail.
