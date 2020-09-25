From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix `nginx`-config for Nextcloud 19 and older
Date: Fri, 25 Sep 2020 12:29:01 +0000
Message-ID: <97666.c698900367@nixpkgs.nixlore.dev>
In-Reply-To: <97666@nixpkgs.nixlore.dev>
References: <97666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97666#issuecomment-698900367
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I guess I found a way, but now I get

```
error: attribute 'buildEnv' missing, at [...]nixos/modules/services/web-apps/nextcloud.nix:13:7
```

Edit: maybe I have to update stable nixos as well...
Edit2: Nope, that didn't do the trick...
