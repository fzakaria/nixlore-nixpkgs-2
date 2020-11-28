From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 28 Nov 2020 19:17:05 +0000
Message-ID: <103077.c735278895@nixpkgs.nixlore.dev>
In-Reply-To: <103077@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#issuecomment-735278895
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh ok, didn't know that, is there a way to check it locally as nix-build succeeds anyway ?

This one is easy:

```
nix-env -qa --json --file . --arg config '{ allowAliases = false; }'
```
