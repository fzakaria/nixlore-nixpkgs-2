From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3.pyinstaller
Date: Sun, 21 Apr 2024 14:10:33 +0000
Message-ID: <249327.c2068058518@nixpkgs.nixlore.dev>
In-Reply-To: <249327@nixpkgs.nixlore.dev>
References: <249327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249327#issuecomment-2068058518
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did some digging on previous attempts at `pyinstaller` and found some abandoned PRs:
- #129344 packaged `pyinstaller` in [this commit](https://github.com/NixOS/nixpkgs/pull/129344/commits/a9e10daa84ba04175708489e217003b34293897d) itself but got abandoned due to complexity.
- #224865 was in partial effort of packaging `pyinstaller` by packaging one of its dependencies.
- #261218 also added `pyinstaller` as a dependency for another package [here](https://github.com/NixOS/nixpkgs/pull/261218/files#diff-c1c2c6c4d339a97a035ec66ddae82ccf1f356d8c0ebea9ba31908aa9305fd2d9).

Perhaps someone coming to this issue looking for the package can try it themselves using these attempts as a base.
