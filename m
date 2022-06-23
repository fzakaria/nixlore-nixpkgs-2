From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepwave: init at 0.0.11
Date: Thu, 23 Jun 2022 05:03:13 +0000
Message-ID: <178145.c1163931872@nixpkgs.nixlore.dev>
In-Reply-To: <178145@nixpkgs.nixlore.dev>
References: <178145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178145#issuecomment-1163931872
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the C++ extension seems to fail on ofborg: https://logs.nix.ci/?key=nixos/nixpkgs.178145&attempt_id=9d749544-a827-427f-bfdf-495772d59ddc

Also, I think it makes sense to restrict the supported platforms for this package (to x86_64-linux maybe)?
