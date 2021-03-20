From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.ckcc-protocol: 1.0.3 -> 1.1.0
Date: Sat, 20 Mar 2021 15:00:22 +0000
Message-ID: <116585.r616918778@nixpkgs.nixlore.dev>
In-Reply-To: <116585@nixpkgs.nixlore.dev>
References: <116585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116585#pullrequestreview-616918778
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116585#issuecomment-803368605)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116585/results/python38Packages.ckcc-protocol/bin]$ ckcc hsm
Traceback (most recent call last):
[...]
KeyError: 'Could not find Coldcard!'
```

Update looks good to me. The absence of hardware is detected.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
