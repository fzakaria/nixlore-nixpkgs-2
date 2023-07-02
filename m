From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.matplotlib: disable tkinter for PyPy
Date: Sun, 02 Jul 2023 17:07:32 +0000
Message-ID: <241017.c1616736243@nixpkgs.nixlore.dev>
In-Reply-To: <241017@nixpkgs.nixlore.dev>
References: <241017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241017#issuecomment-1616736243
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since when do we have rules for this?
> 
> Also I am not sure what I should write meaningful into that other than: `fix build for pypy` which is already written into the first line.

You could explain the root cause for the need of disabling tk in the case of PyPy which fixes the build.
