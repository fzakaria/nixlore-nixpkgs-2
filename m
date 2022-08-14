From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 14 Aug 2022 15:49:10 +0000
Message-ID: <161805.c1214404235@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1214404235
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there's an [option](https://github.com/outline/outline/blob/v0.65.2/.env.sample#L120-L122) to disable that, but its not exposed in the module yet (among a few others, which should probably be added before merging). I'll add them later, but for now you could try this:

```nix
{
  systemd.services.outline.environment.FORCE_HTTPS = false;
}
```
