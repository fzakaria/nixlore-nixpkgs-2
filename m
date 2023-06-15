From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 15 Jun 2023 16:02:10 +0000
Message-ID: <236295.c1593344192@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1593344192
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CobaltCause alright, it does use authentication, but my point is that you don't need to supply the password and it connects, that's how you know you're on the socket.

how about adding a line like 
`          uri = mkIf cfg.database.createLocally "postgresql:///lemmy";`
in the mkDefault section ?
Just a thought to make this easier for first comers and to reduce the initial steps to start an instance ?
