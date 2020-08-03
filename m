From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build(deps): bump technote-space/get-diff-action from v2.0.2 to v2.0.3
Date: Mon, 03 Aug 2020 08:15:43 +0000
Message-ID: <94593.rc464260849@nixpkgs.nixlore.dev>
In-Reply-To: <94593.patch.e6b686daeaed@nixpkgs.nixlore.dev>
References: <94593@nixpkgs.nixlore.dev> <94593.patch.e6b686daeaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94593#discussion_r464260849
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -10,6 +10,8 @@ jobs:
>      runs-on: ubuntu-latest
>      steps:
>      - uses: actions/checkout@v2
> +      with:
> +        fetch-depth: 0

Why is this required now?
