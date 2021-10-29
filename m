From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Fri, 29 Oct 2021 18:38:14 +0000
Message-ID: <141684.c954965741@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-954965741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should be easy enough to fix

librsvg
```
ld: framework not found Foundation
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

jedi has a test failure around import differences between platforms, which we probably don't care about
