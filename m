From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: 3.43.0 -> 3.46.2
Date: Tue, 04 Oct 2022 19:35:32 +0000
Message-ID: <194115.r1130513067@nixpkgs.nixlore.dev>
In-Reply-To: <194115@nixpkgs.nixlore.dev>
References: <194115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194115#pullrequestreview-1130513067
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to build and launch the app on x86_64-darwin. I was also able to launch it on x86_64-linux, but I did need to run `losslesscut --disable-seccomp-filter-sandbox` as described in #176962.

Result of `nixpkgs-review pr 194115` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- losslesscut-bin

Result of `nixpkgs-review pr 194115` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- losslesscut-bin

Reviewed-by: abathur <abathur@users.noreply.github.com>
