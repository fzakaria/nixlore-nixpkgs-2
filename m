From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: narrow pull_request event types
Date: Sun, 02 Aug 2020 05:11:07 +0000
Message-ID: <94511.rc464032701@nixpkgs.nixlore.dev>
In-Reply-To: <94511.rc464032681@nixpkgs.nixlore.dev>
References: <94511@nixpkgs.nixlore.dev> <94511.rc464032681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94511#discussion_r464032701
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

https://docs.github.com/en/actions/reference/events-that-trigger-workflows#pull_request
