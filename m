From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Sat, 08 Apr 2023 23:55:57 +0000
Message-ID: <225349.c1501000170@nixpkgs.nixlore.dev>
In-Reply-To: <225349@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#issuecomment-1501000170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is basically the opposite of #212800.

My change at least proposes to document the behavior somehow. I don't strongly care what it will be, I just don't want to spend hours debugging `buildGoModule` trying to figure out what's wrong with my `vendor/` directory. Note also how #212800 broke some packages.

I think the adaptations these maintainers did were justified never the less. I see this PR as an improvement on top of #212800.
