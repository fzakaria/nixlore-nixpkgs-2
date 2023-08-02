From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Wed, 02 Aug 2023 04:35:49 +0000
Message-ID: <246506.c1661481601@nixpkgs.nixlore.dev>
In-Reply-To: <246506@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#issuecomment-1661481601
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it all built, thanks for the help!

nw!

Now, I think if you want a better chance of being merged, you'll have to squash all these commits into a single commit titled `nhost: init at 1.5.2`. You can also create two commits, a first one where you add yourself to the maintainers file, `maintainers: add andr-ec`, and then the rest of your changes `nhost: init at 1.5.2`.

You'll probably be using `git rebase -i <commit before your first>`, you can read more about it [here](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History).
