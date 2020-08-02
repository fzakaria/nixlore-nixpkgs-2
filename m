From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: narrow pull_request event types
Date: Sun, 02 Aug 2020 05:10:52 +0000
Message-ID: <94511.rc464032681@nixpkgs.nixlore.dev>
In-Reply-To: <94511.patch.a6d3a55ec36e@nixpkgs.nixlore.dev>
References: <94511@nixpkgs.nixlore.dev> <94511.patch.a6d3a55ec36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94511#discussion_r464032681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -2,6 +2,7 @@ name: actions
>  
>  on:
>    pull_request:
> +    types: [ opened, synchronize ]

It should already more or less of what you are proposing:

```
Note: By default, a workflow only runs when a pull_request's activity type is opened, synchronize, or reopened. To trigger workflows for more activity types, use the types keyword.
```
