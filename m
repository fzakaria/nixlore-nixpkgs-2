From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale module: warning about strict reverse path filtering should be disable-able
Date: Wed, 05 Oct 2022 17:09:44 +0000
Message-ID: <194623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194623
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I really appreciate this message, but also would like to be able to disable it. Most of my Tailscale machines are not exit nodes, nor do they act as subnet routers, hence I would prefer to leave strict filtering enabled and also not have these warnings.

It seems like a small thing, but these warnings tend to make me blind to other new, more relevant warnings.

```
trace: warning: Strict reverse path filtering breaks Tailscale exit node use and some subnet routing setups. Consider setting `networking.firewall.checkReversePath` = 'loose'
```

I'm hacking on something here: https://github.com/colemickens/nixpkgs/tree/tailscale-path-warning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194623
