From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Sun, 09 May 2021 22:15:05 +0000
Message-ID: <121536.c835907122@nixpkgs.nixlore.dev>
In-Reply-To: <121536@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#issuecomment-835907122
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the patch is still valid, since having {} in the panic message could cause rust to think it should be formatted. Not sure what the results are when you have those in the panic text for whatever reason.

But we can go both ways, doesn't matter much to me. Do you prefer to not apply the other patch for now?
