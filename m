From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: check for targetPlatform.linker to determine if gold is available
Date: Tue, 08 Jun 2021 19:29:35 +0000
Message-ID: <126205.c857045810@nixpkgs.nixlore.dev>
In-Reply-To: <126205@nixpkgs.nixlore.dev>
References: <126205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126205#issuecomment-857045810
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `linker == "gold"` would be gold is the default linker _everywhere_, which hasn't been set up yet. I think you want to change the conditions so it's that or what we we've got, so "use gold if gold is the default, or bfd is the default and these other conditions are met".

Not sure if I quite understood you correctly, is 7babbf76889 what you had in mind?
