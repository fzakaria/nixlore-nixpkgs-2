From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: adding labels doesn't require commit rights
Date: Sat, 11 Jul 2020 16:51:45 +0000
Message-ID: <92941.rc453213077@nixpkgs.nixlore.dev>
In-Reply-To: <92941.rc453211349@nixpkgs.nixlore.dev>
References: <92941@nixpkgs.nixlore.dev> <92941.rc453211349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92941#discussion_r453213077
X-GitHub-Login: philandstuff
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

That might be the case, but I think the language of github permissions is too low-level for this doc. Users shouldn’t need to understand the low level github permissions system, and how that maps on to teams in the NixOS org. The important question is, “what governs whether a user can add labels to PRs in the NixOS org?”, in language the user understands and can take action on.

I think it might be as simple as “all package maintainers” or “all NixOS org members” (“but who gets to be an org member?” is the natural question arising here)
