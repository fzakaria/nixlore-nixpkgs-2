From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsx: 1.0.5 -> 1.0.6
Date: Wed, 11 Aug 2021 07:38:29 +0000
Message-ID: <133471.r727150895@nixpkgs.nixlore.dev>
In-Reply-To: <133471@nixpkgs.nixlore.dev>
References: <133471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133471#pullrequestreview-727150895
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/133471#issuecomment-896573792)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-133471]$ echo nixos.org | ./results/dnsx/bin/dnsx -resp

      _             __  __
   __| | _ __   ___ \ \/ /
  / _' || '_ \ / __| \  / 
 | (_| || | | |\__ \ /  \ 
  \__,_||_| |_||___//_/\_\ v1.0.6

		projectdiscovery.io

Use with caution. You are responsible for your actions
Developers assume no liability and are not responsible for any misuse or damage.
nixos.org [3.67.234.155]
nixos.org [18.192.76.182]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
