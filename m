From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Tue, 10 May 2022 15:15:56 +0000
Message-ID: <166010.c1122530913@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1122530913
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realized that apparently keepassxc doesn't build on a mac since a few months: https://hydra.nixos.org/build/175226618
> 
> Is this the same (or similar) build failure that we have here?

Is it time to release this nice update with;

```
meta = {
  # ref to issue/explanation
  # `true` is for everything
  broken = stdenv.isDarwin; 
};
```
