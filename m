From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.8.8 -> 1.8.9
Date: Sun, 03 Jan 2021 18:39:25 +0000
Message-ID: <108214.c753659036@nixpkgs.nixlore.dev>
In-Reply-To: <108214@nixpkgs.nixlore.dev>
References: <108214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108214#issuecomment-753659036
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2chilled when push comes to shove, there's always `buildFHSUserEnv` (e.g. https://vaibhavsagar.com/blog/2018/03/17/faking-non-nixos-stack/) - I'll try to take a look and see what I can do; do you know where / when pcloud tries to launch `wget`?
