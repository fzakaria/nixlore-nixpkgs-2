From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 17:53:20 +0000
Message-ID: <243726.c1637151276@nixpkgs.nixlore.dev>
In-Reply-To: <243726@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#issuecomment-1637151276
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eclairevoyant I think that this post install is completely not necessary, since we are making completely new service definition. But I might be missing somethings

All the postInstall is doing is copying a file and creating a dir. Nothing else. It can safely be dropped
