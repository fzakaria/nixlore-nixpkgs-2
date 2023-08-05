From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PM2 not a startup process
Date: Sat, 05 Aug 2023 09:58:39 +0000
Message-ID: <246807.c1666459091@nixpkgs.nixlore.dev>
In-Reply-To: <246807@nixpkgs.nixlore.dev>
References: <246807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246807#issuecomment-1666459091
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug. 

`pm2 startup` is just a convenience for creating a systemd unit, but you can create this yourself.
