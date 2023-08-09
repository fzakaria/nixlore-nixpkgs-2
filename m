From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 19:32:20 +0000
Message-ID: <246447.c1672027497@nixpkgs.nixlore.dev>
In-Reply-To: <246447@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#issuecomment-1672027497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@miangraham I'm not sure what you mean, that check seemed to run fine. The only notably line in the logs there relates to `hmac_key`, but the service didn't fail because of that
```
machine # [    8.709371] invidious-start[937]: 2023-07-12 15:07:37 UTC [warn]
  Please configure hmac_key by July 1st, see more here: https://github.com/iv-org/invidious/issues/3854
```
