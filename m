From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.66.0 -> 0.76.1
Date: Wed, 10 May 2023 03:18:24 +0000
Message-ID: <230746.c1541285010@nixpkgs.nixlore.dev>
In-Reply-To: <230746@nixpkgs.nixlore.dev>
References: <230746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230746#issuecomment-1541285010
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to exclude the test with [excludedPackages](https://nixos.org/manual/nixpkgs/unstable/#var-go-excludedPackages), but I think it's part of the same package as the main program. Maybe it needs to be skipped by patching the test file. Do you have access to a darwin machine to debug and test this? Otherwise I'll continue looking at it.
