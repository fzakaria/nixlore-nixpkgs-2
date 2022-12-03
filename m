From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Always symlink nginx configuration to /etc/nginx/nginx.conf
Date: Sat, 03 Dec 2022 00:32:10 +0000
Message-ID: <164100.c1335986233@nixpkgs.nixlore.dev>
In-Reply-To: <164100@nixpkgs.nixlore.dev>
References: <164100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164100#issuecomment-1335986233
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to oppose this PR in principle... but I can't because of practicality. I have found too many cases where **not** symlinking to `/etc` has been a big problem. In my experience there is a bunch of software which won't properly `reload` when its configuration file doesn't have a stable path.

I vote to merge with an added note that I feel like NixOS needs a better solution. Maybe someone will eventually create one :smile:
