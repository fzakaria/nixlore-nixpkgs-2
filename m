From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: 10.3.1 -> 10.8.0
Date: Wed, 14 Sep 2022 18:38:22 +0000
Message-ID: <191199.c1247160001@nixpkgs.nixlore.dev>
In-Reply-To: <191199@nixpkgs.nixlore.dev>
References: <191199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191199#issuecomment-1247160001
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj I added the `meta.mainProgram` change. 

I did not add a link since the existing version in nixpkgs does not have a `cypress` link. Since this is a version upgrade PR, I do not believe it should introduce such a change. I suggest if you would like a lower cased link then you could make such a change in a future PR.

```bash
❯ nix build nixpkgs#cypress

❯ ls result/bin/
Cypress  resources

❯ nix build .#cypress
warning: Git tree '/home/ana/git/nixos/nixpkgs' is dirty

❯ ls result/bin
Cypress  resources
```
