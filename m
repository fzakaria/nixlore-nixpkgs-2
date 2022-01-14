From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 16:42:38 +0000
Message-ID: <153072.r853039073@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#pullrequestreview-853039073
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great work! Thanks for doing it! I've tried it out now and got it working, but ran into some issues which I've addressed in separate comments.

Additionally, I'm wondering what the reasoning behind the directory structure is: could all the `etc` files be kept in `/etc` instead of `/var/lib`? Could the `tmp` folder actually be a `/tmp` folder? Do the binaries have to be kept in `/etc`?
