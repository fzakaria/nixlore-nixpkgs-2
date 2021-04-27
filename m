From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: update SystemCallFilters
Date: Tue, 27 Apr 2021 19:21:18 +0000
Message-ID: <120913.c827856388@nixpkgs.nixlore.dev>
In-Reply-To: <120913@nixpkgs.nixlore.dev>
References: <120913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120913#issuecomment-827856388
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please provide some more information here? I have some questions.

- What is the problem here? You are showing some log lines followed by a core dump but I don't get how they explain why the service crashes. Also I don't really get what the problem is at all.
- How did you arrive to this solution? Was it just trial and error or do you have some additional knowledge about why these SystemCallFilters are not needed?

Also could you be more specific in the commit message? If I understand this right you are *fixing* something here, not just *optimizing*.
