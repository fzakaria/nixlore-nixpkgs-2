From: "ivxvm" <ivxvm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unity installed by unityhub crashes after opening projects
Date: Tue, 02 Jun 2020 21:31:53 +0000
Message-ID: <89190.c637817986@nixpkgs.nixlore.dev>
In-Reply-To: <89190@nixpkgs.nixlore.dev>
References: <89190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89190#issuecomment-637817986
X-GitHub-Login: ivxvm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I experience the same issues. Worth noting, I tried manually running Unity executable installed by Unity Hub and for latest LTS this worked:
```
steam-run ./Unity/Hub/Editor/2018.4.23f1/Editor/Unity
```
But it's still pretty unusable because with this approach UI is too buggy (for example dialog windows are closing themselves straight after opening, so there's no way to do many configuration things).
