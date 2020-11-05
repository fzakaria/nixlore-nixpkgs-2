From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Thu, 05 Nov 2020 21:41:02 +0000
Message-ID: <102662.c722661894@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-722661894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth we could create a staging-release project, and just have the PR's queued to merge. 

But I wouldn't be opposed to having a `staging-20.09` and a `staging-next-20.09`.

Taking a step back and looking at the process though. Was there a way to prevent some of these backports before branch-off? Obviously security patches will trickle in, but a lot of these items look like they weren't stabilized (enough) during ZHF.
