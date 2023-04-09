From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Sun, 09 Apr 2023 07:58:05 +0000
Message-ID: <225349.c1501069478@nixpkgs.nixlore.dev>
In-Reply-To: <225349@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#issuecomment-1501069478
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not just thinking about nixpkgs, I'm thinking about external usage. I do not see the justification in changing it after it's been like that for three years.

I understand. In the current form of the PR, I also added a comment near where `preBuild = args.preBuild` to perhaps warn against future changes of that section.
