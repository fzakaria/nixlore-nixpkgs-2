From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.2.0 -> 7.0.0
Date: Tue, 22 Mar 2022 21:55:23 +0000
Message-ID: <165291.c1075681177@nixpkgs.nixlore.dev>
In-Reply-To: <165291@nixpkgs.nixlore.dev>
References: <165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165291#issuecomment-1075681177
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. Looks like the simplest plan will be to just delete the clipboard support -- the commit doesn't seem to revert very cleanly once we hit 7.0-rc. I'll try to get a patch taking that out in the next few days.
