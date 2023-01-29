From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add gou4shi1
Date: Sun, 29 Jan 2023 16:46:16 +0000
Message-ID: <213361.c1407713061@nixpkgs.nixlore.dev>
In-Reply-To: <213361@nixpkgs.nixlore.dev>
References: <213361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213361#issuecomment-1407713061
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, glad to have you onboard!
I am trying to help to help on some structural topics:
Likely it would have been enough if you integrate this commit to the other PR, but as first commit in the chain. Now you have the situation that your first PR does depend on the other and no one can merge the other until this is done and the first pr was rebased (to not have un-evaluatable commits in the history). 

Beside that you can likely squash commits together (on both PRs), the commit history should not contain the walk to the final change, but the change itself (possibly splitted in multiple commits, if multiple things that can stand alone without the other changes are done in a PR). The contribution guidelines (linked in the PR template) is possibly something you want to cross check including the part of the nixpkgs manual about submitting changes (linked there aswell).
