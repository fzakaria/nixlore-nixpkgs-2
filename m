From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.0.13 -> 2.0.14
Date: Thu, 17 Jun 2021 12:54:42 +0000
Message-ID: <127188.r686269697@nixpkgs.nixlore.dev>
In-Reply-To: <127188@nixpkgs.nixlore.dev>
References: <127188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127188#pullrequestreview-686269697
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127188#issuecomment-863211644)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127188]$ ./results/chezmoi/bin/chezmoi state data
{
  "entryState": {
    "/home/fabaff/.cache": "{\n  \"type\": \"dir\",\n  \"mode\": 2147484096\n}\n",
    "/home/fabaff/.cache/nixpkgs-review": "{\n  \"type\": \"dir\",\n  \"mode\": 2147484141\n}\n",
    "/home/fabaff/.cache/nixpkgs-review/pr-120927": "{\n  \"type\": \"dir\",\n  \"mode\": 2147484141\n}\n",
    "/home/fabaff/.cache/nixpkgs-review/pr-120927/shell.nix": "{\n  \"type\": \"file\",\n  \"mode\": 420,\n  \"contentsSHA256\": \"8de92b50a75c3ad0ef1a061f8a907f530e06ffb7e3146c4416cc1773354ef1ee\"\n}\n"
  }
}
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
