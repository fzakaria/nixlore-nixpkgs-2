From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-12-09
Date: Tue, 20 Dec 2022 17:19:10 +0000
Message-ID: <205270.c1359826415@nixpkgs.nixlore.dev>
In-Reply-To: <205270@nixpkgs.nixlore.dev>
References: <205270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205270#issuecomment-1359826415
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean by lots of CPU time… the bisect points to a commit in this PR. Now I'm building _everything_, it seems (currently building llvm).

I'm ok with letting it run, but perhaps one of the python maintainers might chip in with a suggestion? I don't know who is most likely to know. I did skim the commits, but nothing obvious jumped out.
