From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.6.0 -> 0.6.1
Date: Mon, 13 Dec 2021 09:17:32 +0000
Message-ID: <150514.r829943010@nixpkgs.nixlore.dev>
In-Reply-To: <150514@nixpkgs.nixlore.dev>
References: <150514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150514#pullrequestreview-829943010
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good to me in itself.
That's more a miss on my part, but let's get bpftrace/bcc tested on libbpf updates too: could you please add

```
  passthru.tests = {
    bpf = nixosTests.bpf;
  };
```
as well?
