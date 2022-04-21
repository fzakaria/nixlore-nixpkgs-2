From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: init at 1.61
Date: Thu, 21 Apr 2022 07:58:58 +0000
Message-ID: <169366.c1104839312@nixpkgs.nixlore.dev>
In-Reply-To: <169366@nixpkgs.nixlore.dev>
References: <169366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169366#issuecomment-1104839312
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not a new package properly speaking, but a new option on an already-existent expression.
> 
> A better description/name for this PR would be `snes9x: enable non-GTK build as option` or something like that.

But it is exposing a new attribute. In this case I would say the difference is less clear. Wouldn't make much sense to say `snes9x: enable non-GTK build as option` like you said because we didn't had `snes9x` before, nor `snes9x-gtk: ...` because this change is not included in `snes9x-gtk`.

I will rewrite de commit description to make this more clear, but I think the current commit message is better than the suggested one.
