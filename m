From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sourcehut: fix #198478
Date: Tue, 01 Nov 2022 01:08:33 +0000
Message-ID: <198720.c1297876759@nixpkgs.nixlore.dev>
In-Reply-To: <198720@nixpkgs.nixlore.dev>
References: <198720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198720#issuecomment-1297876759
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not know if this is still the case, but from my memory `propagatedNativeBuildInputs` will actually inject those dependencies into your runtime configuration.
> 
> If this is still the case you will be indirectly injecting conflicting versions of `sassc` and `node` - `sassc` is not as much of a problem but `node` might be a problem.

This would only be at build time, AFAIK, where it's less likely to be a problem.
