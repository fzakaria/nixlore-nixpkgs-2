From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Tue, 22 Jun 2021 08:57:53 +0000
Message-ID: <126771.c865768122@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-865768122
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want to consider temporarily reverting this, as it currently breaks more machines than it adds support for.

Exactly, not sure why this is still not reverted - from what I understand graphics does not work on any machine using amdgpu at the moment, i.e. any modern AMD-based machine. And this affects both the release version and unstable.

If I was a new user, who would have just installed NixOS on their new fancy AMD machine and it would crash 42 times a day... I don't think I would be too happy and probably would not use NixOS.
