From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio{,-plugins}: move to by-name
Date: Sun, 13 Dec 2026 11:58:16 +0000
Message-ID: <601677.c7671768142@nixpkgs.nixlore.dev>
In-Reply-To: <601677@nixpkgs.nixlore.dev>
References: <601677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601677#issuecomment-7671768142
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I assumed Misty did it because obs-studio already has plenty going on inside its folder even without the helper, and it would get confusing when someone goes to open a new plugin PR. libretro cores are very simple to add, and I really like that.

Either way works for me, unless there's a real benefit to having everything inside the obs-studio folder that I'm not aware of.
