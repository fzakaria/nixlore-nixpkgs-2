From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add option to make certificates world readable
Date: Sun, 04 Apr 2021 06:48:07 +0000
Message-ID: <118428.c812983995@nixpkgs.nixlore.dev>
In-Reply-To: <118428@nixpkgs.nixlore.dev>
References: <118428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118428#issuecomment-812983995
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *am* using nginx as a reverse proxy, it's just that I have more than a web server running. ~I don't think you can reverse proxy IMAPS/SMTPS with nginx~. Apparently it can lol. Still, I don't see the benefit of pushing everything through nginx since I will have to reconfigure a lot of ports for that. Moreover, I seriously doubt that you can reverse proxy FTPS through nginx.
