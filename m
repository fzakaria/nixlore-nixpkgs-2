From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl-sdr only accessible as root
Date: Wed, 09 Dec 2020 21:56:59 +0000
Message-ID: <106461.c742088167@nixpkgs.nixlore.dev>
In-Reply-To: <106461@nixpkgs.nixlore.dev>
References: <106461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106461#issuecomment-742088167
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the plugdev group actually exist?
> I have a `users.groups.plugdev = {};` in my config.

It didn't exist, adding the group indeed fixes the issue. I thought the group would be created automatically.
