From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: clarify staging
Date: Wed, 17 Feb 2021 12:26:48 +0000
Message-ID: <113358.rc577569841@nixpkgs.nixlore.dev>
In-Reply-To: <113358.patch.9c4839fe86f3@nixpkgs.nixlore.dev>
References: <113358@nixpkgs.nixlore.dev> <113358.patch.9c4839fe86f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113358#discussion_r577569841
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -174,10 +174,13 @@ digraph {
> [...]
>      "staging" -> "staging-next" [color="#E85EB0"] [label="stabilization starts"] [fontcolor="#E85EB0"]
>  
> -    master -> "staging-next" -> staging [color="#5F5EE8"] [label="every six hours/any time"] [fontcolor="#5F5EE8"]
> +    master -> "staging-next" -> staging [color="#5F5EE8"] [label="every six hours (GitHub Action)"] [fontcolor="#5F5EE8"]
>  }
>  ```
>  
> +The [GitHub Action](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/merge-staging.yml) brings changes from master to staging-next and from staging-next to staging every 6 hours.

Feels clearer to read to me

```suggestion
[This GitHub Action](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/merge-staging.yml) brings changes from master to staging-next and from staging-next to staging every 6 hours.
```
