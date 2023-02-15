From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.11.2 -> 1.0.2
Date: Wed, 15 Feb 2023 12:41:45 +0000
Message-ID: <203236.c1431308463@nixpkgs.nixlore.dev>
In-Reply-To: <203236@nixpkgs.nixlore.dev>
References: <203236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203236#issuecomment-1431308463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently receiving the following warning with this commit on unstable:

```
2023-02-15 01:02:19,076 fail2ban.configreader   [3568227]: WARNING 'allowipv6' not defined in 'Definition'. Using default one: 'auto'
```

with a pretty default config. I only enabled fail2ban and whitelisted lan IP ranges.
