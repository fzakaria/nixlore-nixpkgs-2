From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpx: 1.0.9 -> 1.1.0
Date: Fri, 25 Jun 2021 19:48:14 +0000
Message-ID: <128093.r693145829@nixpkgs.nixlore.dev>
In-Reply-To: <128093@nixpkgs.nixlore.dev>
References: <128093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128093#pullrequestreview-693145829
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/128093#issuecomment-868792791)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-128093]$ echo discourse.nixos.org | ./results/httpx/bin/httpx -tech-detect

    __    __  __       _  __
   / /_  / /_/ /_____ | |/ /
  / __ \/ __/ __/ __ \|   /
 / / / / /_/ /_/ /_/ /   |
/_/ /_/\__/\__/ .___/_/|_|
             /_/              v1.1.0

		projectdiscovery.io

Use with caution. You are responsible for your actions
Developers assume no liability and are not responsible for any misuse or damage.
https://discourse.nixos.org [Nginx,Discourse,Ruby on Rails]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
