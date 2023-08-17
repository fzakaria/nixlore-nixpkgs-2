From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gpu-screen-recorder_1.0.0_(2022-03-23)_?= =?utf-8?q?=E2=86=92_2023-08-15?=
Date: Thu, 17 Aug 2023 09:40:13 +0000
Message-ID: <249654.c1681961238@nixpkgs.nixlore.dev>
In-Reply-To: <249654@nixpkgs.nixlore.dev>
References: <249654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249654#issuecomment-1681961238
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Latest released version: 2023-08-15
> 
> Is the repo still located at https://git.dec05eba.com/gpu-screen-recorder/? If so, it looks like that the latest release is [3.0.0](https://git.dec05eba.com/gpu-screen-recorder/tree/project.conf#n4) but I can't find the tag for this.
> 
> It up to @babbaj to decide what to do.

Yes that's the correct repo. There are no tags, the latest commit in the master branch is always the most stable and recommended version as there are sometimes new driver bugs that need workarounds.
The actual "version" is what you get with the command `printf "r%s.%s\n" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"` in the git repo which outputs `r367.00dfb69` at the moment.
