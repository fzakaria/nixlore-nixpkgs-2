From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.schwifty: init at 2022.6.0
Date: Thu, 16 Jun 2022 22:09:29 +0000
Message-ID: <177025.r1009750001@nixpkgs.nixlore.dev>
In-Reply-To: <177025@nixpkgs.nixlore.dev>
References: <177025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177025#pullrequestreview-1009750001
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/177025#issuecomment-1158175432)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-177025/results/python310Packages.schwifty/lib/python3.10/site-packages]$ python
Python 3.10.4 (main, Mar 23 2022, 20:25:24) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import schwifty
>>> iban = schwifty.IBAN.generate('DE', bank_code='10010010', account_code='12345')
>>> iban.checksum_digits
'40'
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
