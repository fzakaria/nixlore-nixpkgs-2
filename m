From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sickgear: 0.23.5 -> 0.23.10
Date: Thu, 04 Feb 2021 21:34:46 +0000
Message-ID: <111842.r583832879@nixpkgs.nixlore.dev>
In-Reply-To: <111842@nixpkgs.nixlore.dev>
References: <111842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111842#pullrequestreview-583832879
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111842#issuecomment-773438582)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-111842]$ ./results/sickgear/bin/sickgear 
------------------------------------------------------------------------------------------------------------------
2019 Jan: You can now run sickgear.py directly (SickBeard.py now serves as a legacy convenience which prints this message on every startup)
------------------------------------------------------------------------------------------------------------------
Data directory: /nix/store/a87m1x6pzsl6vrqmjfhf1j581672lpvl-sickgear-0.23.10 must be writable (write permissions). Exiting.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
