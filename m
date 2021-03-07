From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: require one of users.users.name.{isSystemUser,isNormalUser}
Date: Sun, 07 Mar 2021 14:46:45 +0000
Message-ID: <115332.c792290557@nixpkgs.nixlore.dev>
In-Reply-To: <115332@nixpkgs.nixlore.dev>
References: <115332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792290557
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a good point because [nobody/nogroup shouldn't be used](https://github.com/NixOS/nixpkgs/issues/55370). Someone **should** open an issue about `createHome`, but I'm not sure when I'll get around to it. I haven't been able to prioritize it *yet*. The issue exists in my brain, at least :smile:
