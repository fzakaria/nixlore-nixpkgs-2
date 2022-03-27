From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gmailctl: 0.10.0 -> unstable-2022-03-24"
Date: Sun, 27 Mar 2022 16:46:54 +0000
Message-ID: <165965.c1079968175@nixpkgs.nixlore.dev>
In-Reply-To: <165965@nixpkgs.nixlore.dev>
References: <165965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165965#issuecomment-1079968175
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to revert this.
> 
> unstable version is required because of [mbrt/gmailctl#232](https://github.com/mbrt/gmailctl/issues/232) and [mbrt/gmailctl@484bb68](https://github.com/mbrt/gmailctl/commit/484bb689866987580e0576165180ef06375a543f)

This is still unacceptable that you merge a PR of yours like that without waiting for approval from (active) maintainer, I was about to report you because I suspected it was an attempt to infect all Nixpkgs users of this package with malware coded into gmailctl. Never the less, please create another PR that adds a comment explaining why an unstable version is needed.
