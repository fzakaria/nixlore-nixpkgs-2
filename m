From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] writeTextFile: only accept boolean `executable` overrides
Date: Wed, 31 May 2023 02:31:17 +0000
Message-ID: <235001.c1569407587@nixpkgs.nixlore.dev>
In-Reply-To: <235001@nixpkgs.nixlore.dev>
References: <235001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235001#issuecomment-1569407587
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not really see the point for such a mass rebuild. Just reverting the previous one is enough.
Also as @ncfavier says, other phases, probably defined by users, may access `executable` at runtime. Moving `executable` into eval-time would break them.
