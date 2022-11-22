From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.probe-rs.probe-rs-debugger
Date: Tue, 22 Nov 2022 03:01:17 +0000
Message-ID: <202283.c1322963938@nixpkgs.nixlore.dev>
In-Reply-To: <202283@nixpkgs.nixlore.dev>
References: <202283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202283#issuecomment-1322963938
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at building this myself using `yarn2nix`, and although I can `yarn compile` successfully I get stuck with the below error when I try to build with `mkYarnPackage`:
```
Error: Couldn't find any versions for "webpack" that matches "^5.70.0" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
```

I'm not a heavy vscode or yarn user, so debugging what's going on has been difficult and I would appreciate any help.
