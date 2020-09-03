From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 03 Sep 2020 14:14:25 +0000
Message-ID: <91121.c686521490@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-686521490
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my haste to reply, I didn't realize Jon's test failure had nothing to do with nginx/apache. :facepalm: 

I'm not sure how the finished target is being reached before the on-disk certs are up to date. To the best of my understanding, that's impossible because the renewal service's script moves them into place and systemd won't mark the unit complete until that script exits. I'll see if I can figure it out tonight.
