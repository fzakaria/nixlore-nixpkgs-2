From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyun-cli: 3.0.109 -> 3.0.110
Date: Sat, 05 Mar 2022 08:36:09 +0000
Message-ID: <162833.r900934344@nixpkgs.nixlore.dev>
In-Reply-To: <162833@nixpkgs.nixlore.dev>
References: <162833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162833#pullrequestreview-900934344
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not report its proper version:

```session
$ ./results/aliyun-cli/bin/aliyun --version
Alibaba Cloud Command Line Interface Version 0.0.1
```

Because Go build flags list should be `ldflags` and not `ldFlags`
