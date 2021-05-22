From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 17:23:34 +0000
Message-ID: <123896.c846438962@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#issuecomment-846438962
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set up pantalaimon in non-headless mode, and two users login, I think two pantalaimon user services will start up and attempt to open the same port. I don't see any nice solution right now.
