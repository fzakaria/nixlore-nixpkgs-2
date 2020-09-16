From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Wed, 16 Sep 2020 14:02:04 +0000
Message-ID: <97298.c693426679@nixpkgs.nixlore.dev>
In-Reply-To: <97298@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#issuecomment-693426679
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr, try rebasing this on master & seeing if the EditorConfig error disappears. Easier than trying to explain.

```bash
git checkout master
git pull upstream master 
git checkout feat/filebot 
git rebase -i master 
git push -f
```
