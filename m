From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: 0.9.27 -> unstable-2021-10-09
Date: Mon, 11 Oct 2021 01:03:17 +0000
Message-ID: <141201.c939594036@nixpkgs.nixlore.dev>
In-Reply-To: <141201@nixpkgs.nixlore.dev>
References: <141201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141201#issuecomment-939594036
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Darwin cache is still catching up, would need to rebuild quite a bit to test out this PR.
>
> you could apply the patch to a old enough nixpkgs like so
>
> ```
> git apply - <<< $(curl https://github.com/NixOS/nixpkgs/commit/ba7f3c7d719dc3c3fd114c61ec68148bb89fca21.patch)
> ```
Thanks. Build failure on Darwin: http://ix.io/3Bpd, this patch is applied on top of 8b9c30d55dfd3a8050ab0a321ac801236c189bd4
