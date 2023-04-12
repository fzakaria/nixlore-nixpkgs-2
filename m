From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_gpt: 0.7.3 -> 0.8.8
Date: Wed, 12 Apr 2023 17:32:22 +0000
Message-ID: <225840.c1505666917@nixpkgs.nixlore.dev>
In-Reply-To: <225840@nixpkgs.nixlore.dev>
References: <225840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225840#issuecomment-1505666917
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, checking `man nix-build`, I noticed this line:
```
   Build the GNU Hello package from the latest revision of the master branch of Nixpkgs:

       $ nix-build https://github.com/NixOS/nixpkgs/archive/master.tar.gz -A hello
```
so I think `nix-build . -A shell_gpt` should work.
