From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 03 Aug 2023 14:29:19 +0000
Message-ID: <237892.c1664092197@nixpkgs.nixlore.dev>
In-Reply-To: <237892@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#issuecomment-1664092197
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Here's a couple of steps that should help you fixing the current issue:

0. `cd /home/.../nixpkgs`
1. `git checkout master`
2. `git remote add upstream git@github.com:NixOS/nixpkgs.git`
3. `git fetch --all`
4. `git reset upstream/master --hard`
5. `git push`
6. `git checkout update-pharo`
7. `git rebase master`
8. `git push -f`
