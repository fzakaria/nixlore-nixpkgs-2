From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 11:21:40 +0000
Message-ID: <123896.c850983470@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#issuecomment-850983470
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added a test for mjolnir and formatted the tests with `nixpkgs-fmt`. 

The test creates a homeserver, then a mjolnir instance with pantalaimon and finally a client which registers, creates a moderator room and invites mjolnir to that room. The test is successful when mjolnir logs its "Startup complete. Now monitoring rooms" message.
