From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: adding labels doesn't require commit rights
Date: Sat, 11 Jul 2020 16:32:29 +0000
Message-ID: <92941.rc453211349@nixpkgs.nixlore.dev>
In-Reply-To: <92941.patch.18cbfeae41c7@nixpkgs.nixlore.dev>
References: <92941@nixpkgs.nixlore.dev> <92941.patch.18cbfeae41c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92941#discussion_r453211349
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.xml b/doc/contributing/reviewing-contributions.xml
> @@ -49,7 +49,7 @@
>    <itemizedlist>
>     <listitem>
>      <para>
> -     Add labels to the pull request. (Requires commit rights)
> +     Add labels to the pull request. (Requires maintainer rights)

s/maintainer/triage/

The maintainer privilege set is different from the triage privilege set on GitHub (see: https://docs.github.com/en/github/setting-up-and-managing-organizations-and-teams/repository-permission-levels-for-an-organization#repository-access-for-each-permission-level).
