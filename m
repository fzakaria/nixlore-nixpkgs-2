From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editorconfig check: instruct user what to do
Date: Wed, 28 Apr 2021 18:18:53 +0000
Message-ID: <121063.rc622429254@nixpkgs.nixlore.dev>
In-Reply-To: <121063.rc622423950@nixpkgs.nixlore.dev>
References: <121063@nixpkgs.nixlore.dev> <121063.rc622423950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121063#discussion_r622429254
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -3,7 +3,7 @@ name: "Checking EditorConfig"
>  permissions: read-all
>  
>  on:
> -  pull_request_target:
> +  pull_request:

I don't think it really needs _target? User github token should be enough to fetch the pull request metadata.
