From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Add 'how to request merging rights'
Date: Fri, 27 Nov 2020 03:25:40 +0000
Message-ID: <101806.rc531364388@nixpkgs.nixlore.dev>
In-Reply-To: <101806.patch.5c931c7299df@nixpkgs.nixlore.dev>
References: <101806@nixpkgs.nixlore.dev> <101806.patch.5c931c7299df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101806#discussion_r531364388
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.xml b/doc/contributing/reviewing-contributions.xml
> @@ -515,19 +515,19 @@
> [...]
>  <!--
> -The following paragraph about how to deal with unactive contributors is just a
> +The following paragraphs about how to deal with unactive contributors is just a
>  proposition and should be modified to what the community agrees to be the right
>  policy.
> 
>  <para>Please note that contributors with commit rights unactive for more than
>    three months will have their commit rights revoked.</para>

While you're here, it might be worth mentioning https://github.com/NixOS/rfcs/blob/master/rfcs/0055-retired-committers.md - so the policy would be something along the lines of "Please note that per <link xlink:href="https://github.com/NixOS/rfcs/blob/master/rfcs/0055-retired-committers.md">RFC #55</link>, contributors with commit rights to nixpkgs who are inactive for more than a year will become retired contributors."

...but that's also possibly worth a separate CL.
