From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_pigeonhole: Add/build with managesieve support
Date: Sun, 20 Mar 2022 14:18:05 +0000
Message-ID: <164957.c1073261237@nixpkgs.nixlore.dev>
In-Reply-To: <164957@nixpkgs.nixlore.dev>
References: <164957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164957#issuecomment-1073261237
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like --with-managesieve is indeed on by default in pigeonhole 0.5.18. My bad! Could have sworn that it didn't work without before with that very error because I also added this flag to my server's configuration, but it seems that it works fine without now.
