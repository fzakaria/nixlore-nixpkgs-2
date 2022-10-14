From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Fri, 14 Oct 2022 05:12:45 +0000
Message-ID: <195416.c1278493083@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1278493083
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I'm currently still figuring out the handling of some weird
> behaviour when a menuprogram other than menuChoice.
> Maybe the deps of the script shouldn't be appended to $PATH, but instead
> $PATH should be set to the deps?

$PATH can be explicitly set for `mepo_ui_helper_menu.sh` now, however for scripts that depend on one another we have to preserve the original $PATH to allow users to override.

> Also, your patch is missing the `bc` dep for `mepo_ui_helper_pref_pan.sh`

Nice catch!
