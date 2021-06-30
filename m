From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsx: 1.0.4 -> 1.0.5
Date: Wed, 30 Jun 2021 06:55:25 +0000
Message-ID: <128709.r695757126@nixpkgs.nixlore.dev>
In-Reply-To: <128709@nixpkgs.nixlore.dev>
References: <128709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128709#pullrequestreview-695757126
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/128709#issuecomment-871142600)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-128709]$ echo nixos.org | ./results/dnsx/bin/dnsx -resp

      _             __  __
   __| | _ __   ___ \ \/ /
  / _' || '_ \ / __| \  / 
 | (_| || | | |\__ \ /  \ 
  \__,_||_| |_||___//_/\_\ v1.0.5

		projectdiscovery.io

Use with caution. You are responsible for your actions
Developers assume no liability and are not responsible for any misuse or damage.
nixos.org [159.65.118.56]
nixos.org [3.67.153.12]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
