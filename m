From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pahole: 1.24-unstable-2023-03-02 -> 1.25
Date: Tue, 18 Apr 2023 01:13:55 +0000
Message-ID: <226723.c1512300717@nixpkgs.nixlore.dev>
In-Reply-To: <226723@nixpkgs.nixlore.dev>
References: <226723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226723#issuecomment-1512300717
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I saw the release this morning and wanted to find time for this today :)

I notice we never added bpf tests to pahole's passthru, would you mind adding something like ↓ or I'll do it in a follow-up PR
```
  passthru.tests = {
    bpf = nixosTests.bpf;
  };
```

Meanwhile, I think that might work...
@ofborg build nixosTests.bpf
