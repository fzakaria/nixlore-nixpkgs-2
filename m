From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Tue, 21 Feb 2023 13:27:09 +0000
Message-ID: <204005.r1307422014@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#pullrequestreview-1307422014
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IMHO I think we can merge that (I would still add the git dependency I've commented, to avoid weird issues when using the package manager).

The current issues with NixOS can IMO be ironed out in a follow-up PR (finding out the correct port, that is needed, or telling the user a warning to open the firewall when it's closed and there are some issues etc.). But as the current state is broken, I think it's better to get it working again (by merging this PR).

Reviewed-by: Philipp-M <Philipp-M@users.noreply.github.com>
