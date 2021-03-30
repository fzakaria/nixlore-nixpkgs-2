From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 1.13.5 -> 1.13.6
Date: Tue, 30 Mar 2021 15:20:54 +0000
Message-ID: <118040.r624397747@nixpkgs.nixlore.dev>
In-Reply-To: <118040@nixpkgs.nixlore.dev>
References: <118040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118040#pullrequestreview-624397747
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118040#issuecomment-810348590)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118040]$ echo '{"name": "Tom"}' | ./results/dasel/bin/dasel -p json '.name'
"Tom"
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
