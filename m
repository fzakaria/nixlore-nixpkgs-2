From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: remove flaky test
Date: Sat, 04 Sep 2021 00:39:03 +0000
Message-ID: <136642.c912876719@nixpkgs.nixlore.dev>
In-Reply-To: <136642@nixpkgs.nixlore.dev>
References: <136642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136642#issuecomment-912876719
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are right here.
I've tried disableParallellCheck. I think it's worth trying. If we see another occurence of the bug we can always think again.
I've created a clean version of that fix in https://github.com/NixOS/nixpkgs/pull/136645
(I'm not sure why github is not happy with this commit).
