From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: support JIT
Date: Tue, 15 Feb 2022 14:02:12 +0000
Message-ID: <150801.c1040310245@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801#issuecomment-1040310245
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I'm sorry for the noise, but can you take a quick look? These changes feel low-risk to me given default PostgreSQL build left as is, so I'd just go forward but it feels uncomfortable given you raised the point about testing. If you feel we should build JIT version on Hydra I can add a NixOS test -- my concern is about building a package which most users won't need.
