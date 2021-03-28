From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycoin: expose cli via top-level entry
Date: Sun, 28 Mar 2021 19:14:40 +0000
Message-ID: <117883.r622774418@nixpkgs.nixlore.dev>
In-Reply-To: <117883@nixpkgs.nixlore.dev>
References: <117883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117883#pullrequestreview-622774418
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117883#issuecomment-808944201)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117883]$ ./results/pycoin/bin/
b58                block              coinc              keychain           ku                 msg                tx                 
.b58-wrapped       .block-wrapped     .coinc-wrapped     .keychain-wrapped  .ku-wrapped        .msg-wrapped       .tx-wrapped
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
