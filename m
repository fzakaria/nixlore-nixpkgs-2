From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix wording on dockertools
Date: Thu, 27 Aug 2020 06:20:37 +0000
Message-ID: <96424.rc478172654@nixpkgs.nixlore.dev>
In-Reply-To: <96424.patch.4185a80dce72@nixpkgs.nixlore.dev>
References: <96424@nixpkgs.nixlore.dev> <96424.patch.4185a80dce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96424#discussion_r478172654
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
> +   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <emphasis>result</emphasis> is suitable for being loaded into the local image store with <command>docker load ./result</command> or even directly into an image registry (e.g. using <command>skopeo</command>).

```suggestion
   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <emphasis>result</emphasis> is suitable for being loaded into the local image store with <command>docker load -i ./result</command> or even directly into an image registry (e.g. using <command>skopeo</command>).
```
