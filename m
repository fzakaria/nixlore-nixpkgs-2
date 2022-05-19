From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Thu, 19 May 2022 10:04:02 +0000
Message-ID: <170545.c1131496278@nixpkgs.nixlore.dev>
In-Reply-To: <170545@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#issuecomment-1131496278
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've added a couple pretty hacky patches to reduce the number of errors on Darwin (not sure they are the right call ¯\_(ツ)_/¯), and we are now down to one error, which I'm pretty lost on. It's hard to debug since it I can't reproduce it locally.

I could also just add a patch to stop that particular test from running, but I'm hesitant to do that since I don't feel like I have any real understanding of what's causing it.

Anyone got any ideas?
