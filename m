From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix #96408
Date: Thu, 27 Aug 2020 03:04:05 +0000
Message-ID: <96421.rc478002362@nixpkgs.nixlore.dev>
In-Reply-To: <96421.rc477957990@nixpkgs.nixlore.dev>
References: <96421@nixpkgs.nixlore.dev> <96421.rc477957990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96421#discussion_r478002362
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
> @@ -12,7 +12,7 @@
>    <title>buildImage</title>
> 
>    <para>
> -   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the result is suitable for being loaded in Docker with <command>docker load</command>.
> +   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <literal>./result/*</literal> is suitable for being loaded in Docker with <command>docker load</command>.

Or... the author didn't mean _result_ but just plain English "result" - this is how I first read it.
