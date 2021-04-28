From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffuf: 1.3.0 -> 1.3.1
Date: Wed, 28 Apr 2021 21:41:12 +0000
Message-ID: <121086.r647663417@nixpkgs.nixlore.dev>
In-Reply-To: <121086@nixpkgs.nixlore.dev>
References: <121086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121086#pullrequestreview-647663417
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121086#issuecomment-828797761)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121086]$ ./results/ffuf/bin/ffuf 
Encountered error(s): 2 errors occured.
        * -u flag or -request flag is required
        * Either -w or --input-cmd flag is required
[...]                
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
