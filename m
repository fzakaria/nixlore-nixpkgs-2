From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gdown: init at 3.11.1
Date: Fri, 26 Jun 2020 03:03:44 +0000
Message-ID: <91462.c649928472@nixpkgs.nixlore.dev>
In-Reply-To: <91462@nixpkgs.nixlore.dev>
References: <91462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91462#issuecomment-649928472
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Being not familiar enough with the pull request mechanism, how I can get rid of it?

```
git rebase -i HEAD~3

# change pick -> drop on commits you want to drop
# save
git push .. .. --force
```
