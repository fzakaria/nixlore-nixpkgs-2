From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 20:37:32 +0000
Message-ID: <90051.r428409310@nixpkgs.nixlore.dev>
In-Reply-To: <90051@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#pullrequestreview-428409310
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now for real (as of 9c95e8150ab98e6ea68304c0f9cbdcfe04020890):

:+1: change LGTM
:+1: both commits LGTM

> Result of `nixpkgs-review pr 90051` [1](https://github.com/Mic92/nixpkgs-review)
>
>   1 package built:
>
- hamster
>

Tested `programs.hamster.enable = true;` in VM:
:heavy_check_mark: GNOME icon for hamster present
:heavy_check_mark: application can be launched
:heavy_check_mark: entries can be authored
:heavy_check_mark: entries are stored across application sessions

:shipit: Ship it!

Reviewed-by: das-g <das-g@users.noreply.github.com>
