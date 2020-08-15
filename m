From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove modSha256
Date: Sat, 15 Aug 2020 06:29:21 +0000
Message-ID: <93513.c674357159@nixpkgs.nixlore.dev>
In-Reply-To: <93513@nixpkgs.nixlore.dev>
References: <93513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93513#issuecomment-674357159
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > They would get one release time to migrate everything which is the smallest time unit we can give them.
> 
> Why?

This was not present in 20.03. If users upgrade to 20.09 all their packages needs an update. If you have a infrastructure large enough, you may not upgrade all installations at once. The branch off is soonish anyway so these 200 lines should not bother us.
