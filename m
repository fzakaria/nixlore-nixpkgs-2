From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] easyeffects: 6.1.3 -> 6.2.3
Date: Tue, 08 Feb 2022 18:06:47 +0000
Message-ID: <158626.c1032909934@nixpkgs.nixlore.dev>
In-Reply-To: <158626@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626#issuecomment-1032909934
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You only need to squash in your branch in your repository (https://github.com/Obikawa/nixpkgs/tree/easyeffects-update). You can use `git rebase --interactive master` to rebase onto `master` branch (or whatever other branch you want).

In this case, using “Rebase and squash” will work since we want to produce only a single logical commit, it is useless for anything else. The disadvantage is that you will not be able to use `git branch --merged` to find and delete merged branches in your local repository since “rebase and squash” will not update your own repository. But if you do not use that workflow, I guess that is fine.
