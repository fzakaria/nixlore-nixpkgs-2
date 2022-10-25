From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build `chromiumDev`
Date: Tue, 25 Oct 2022 19:16:51 +0000
Message-ID: <195631.c1291024964@nixpkgs.nixlore.dev>
In-Reply-To: <195631@nixpkgs.nixlore.dev>
References: <195631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195631#issuecomment-1291024964
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had time for fixing the configuration phase of `chromiumBeta` today: https://github.com/NixOS/nixpkgs/pull/197779
A full build is still pending (I started one locally and via CI as CI is faster than my setup) and I didn't check `chromiumDev` yet but hopefully there won't be many surprises left (it'd be especially bad if the build would require LLVM 15 as we don't have it in Nixpkgs yet).
