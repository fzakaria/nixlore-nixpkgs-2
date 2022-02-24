From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Prefix $PATH with xdg_utils
Date: Thu, 24 Feb 2022 23:53:06 +0000
Message-ID: <96922.c1050372693@nixpkgs.nixlore.dev>
In-Reply-To: <96922@nixpkgs.nixlore.dev>
References: <96922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96922#issuecomment-1050372693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't touch chrome, but I would prefer that in the future we suffix $PATH with xdg_utils rather than prefix it, so that the implementation of xdg_utils can be overriden at runtime.

Given the option of configurating xdg-open or writing a Bash case-statement I'm always going to go for the latter.
