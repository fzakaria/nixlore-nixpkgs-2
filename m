From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Tue, 08 Sep 2020 23:27:35 +0000
Message-ID: <97479.c689188203@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-689188203
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, people can use @samueldr 's [nix-review-tools](https://github.com/samueldr/nix-review-tools) to create a report which will show which packages are causing the most failures.

I usually do something like:
```
mkdir cache
cd cache
../eval-report $evaluation_id > index.html
xdg-open index.html
```
