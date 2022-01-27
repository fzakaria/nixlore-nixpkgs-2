From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 27 Jan 2022 13:43:17 +0000
Message-ID: <141883.c1023223904@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1023223904
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remember to rebase this branch sometimes
here's my script to do that to master
```bash
#!/usr/bin/env bash
# if not done before 
# git remote add upstream https://github.com/NixOS/nixpkgs.git

git fetch upstream
git checkout master
git rebase upstream/master
git push
```

to update this branch you would add the remote and fetch it, then `git rebase upstream/master`
