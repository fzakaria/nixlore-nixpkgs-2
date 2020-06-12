From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html5validator: init at 0.3.3
Date: Fri, 12 Jun 2020 17:23:05 +0000
Message-ID: <90190.c643394210@nixpkgs.nixlore.dev>
In-Reply-To: <90190@nixpkgs.nixlore.dev>
References: <90190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90190#issuecomment-643394210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.

This can be done with:
```
git reset HEAD~<number_of_commits - 1>
git add -- pkgs/
git commit --amend --no-edit
git push ... ... --force
```
