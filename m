From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Mon, 24 Aug 2020 23:59:45 +0000
Message-ID: <95870.r474005090@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#pullrequestreview-474005090
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM
output LGTM

however, these seem to be a series of applications. Should we do:
```
# all-packages.nix
  pwntools = with python3Packages; toPythonApplication pwntools;
```
?
