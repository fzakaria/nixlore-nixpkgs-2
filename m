From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsx: 1.0.3 -> 1.0.4
Date: Thu, 03 Jun 2021 16:13:04 +0000
Message-ID: <125519.r675473952@nixpkgs.nixlore.dev>
In-Reply-To: <125519@nixpkgs.nixlore.dev>
References: <125519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125519#pullrequestreview-675473952
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125519#issuecomment-853988570)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-125519]$ echo nixos.org | ./results/dnsx/bin/dnsx -resp -a -aaaa

      _             __  __
   __| | _ __   ___ \ \/ /
  / _' || '_ \ / __| \  / 
 | (_| || | | |\__ \ /  \ 
  \__,_||_| |_||___//_/\_\ v1.0.4

                projectdiscovery.io

Use with caution. You are responsible for your actions
Developers assume no liability and are not responsible for any misuse or damage.
nixos.org [3.125.252.47]
nixos.org [18.159.128.50]
nixos.org [2a05:d014:275:cb02:66df:50b:6e56:a6bf]
nixos.org [2a05:d014:275:cb00:ec0d:12e2:df27:aa60]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
