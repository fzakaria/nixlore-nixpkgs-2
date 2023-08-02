From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongocxx: init at 3.8.0
Date: Wed, 02 Aug 2023 04:41:23 +0000
Message-ID: <246425.r1558185651@nixpkgs.nixlore.dev>
In-Reply-To: <246425@nixpkgs.nixlore.dev>
References: <246425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246425#pullrequestreview-1558185651
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Now, I think if you want a better chance of being merged, you'll have to squash all these commits into a single commit titled `mongocxx: init at 3.8.0`. You can also create two commits, a first one where you add yourself to the maintainers file, `maintainers: add adriandole`, and then the rest of your changes `mongocxx: init at 3.8.0`.

You'll probably be using git rebase -i <commit before your first>, you can read more about it [here](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History).
