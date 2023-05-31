From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audacity fails: cannot write to `/run/user/1000`
Date: Wed, 31 May 2023 09:36:01 +0000
Message-ID: <221992.c1569841538@nixpkgs.nixlore.dev>
In-Reply-To: <221992@nixpkgs.nixlore.dev>
References: <221992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221992#issuecomment-1569841538
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved it by looking for every audacity directory in my home folder (with `find ./ -name "*audacity*"`), and then deleting all that I thought my keep state:
```
.config/audacity
.audacity-data
.run-user/audacity-miki/
.local/share/audacity
```
