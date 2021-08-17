From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Tue, 17 Aug 2021 15:24:41 +0000
Message-ID: <134375.c900395210@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#issuecomment-900395210
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should rebase your work then force push, the commit log is too messy now.

Since this is not big diff, maybe `git rebase -i 57b6c8c5b280ac06e1005ba92592b5a213d96695`, drop all the commits listed, readd your package and maintainer info and commit, then `git push origin master -f`.
