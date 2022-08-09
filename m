From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: ssh-keygen fails if directory does not exist
Date: Tue, 09 Aug 2022 09:47:43 +0000
Message-ID: <185760.c1209159517@nixpkgs.nixlore.dev>
In-Reply-To: <185760@nixpkgs.nixlore.dev>
References: <185760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185760#issuecomment-1209159517
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! Maybe the creation of `/etc/ssh` can be removed as well? It looks like it's only there for the sake of key generation.
