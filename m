From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btar: add -fcommon workaround
Date: Thu, 19 May 2022 19:42:37 +0000
Message-ID: <173632.c1132128831@nixpkgs.nixlore.dev>
In-Reply-To: <173632@nixpkgs.nixlore.dev>
References: <173632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173632#issuecomment-1132128831
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't have github thing. Email is fnie. I'll have a look! Thank you!

El Thu, May 19, 2022 at 07:46:33AM -0700, Sergei Trofimovich va escriure:
> @viric , do you have a github mirror of the upstream repository by chance? I did not figure out the way to contribute proper fix upstream. Should be a matter of adding one typedef:
>
> ```diff
> git diff -U10 loadindex.h | cat
> diff --git a/loadindex.h b/loadindex.h
> index b3f2e4d..051e948 100644
> --- a/loadindex.h
> +++ b/loadindex.h
> @@ -1,13 +1,13 @@
>  #include <sys/stat.h>
> 
> -struct IndexElem {
> +typedef struct IndexElem {
>      char *name;
>      time_t mtime;
>      int block;
>      int nblocks;
>      char *signature;
>      int signaturelen;
>      char seen;
>      char is_dir;
>  } *ptr;
> 
> ```
>
> --
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/173632#issuecomment-1131814856
> You are receiving this because you were mentioned.
>
> Message ID: ***@***.***>

--
(Escriu-me xifrat si saps PGP / Write ciphered if you know PGP)
PGP key 7CBD1DA5 - https://emailselfdefense.fsf.org/
