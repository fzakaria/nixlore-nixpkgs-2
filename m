From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editorconfig check: instruct user what to do
Date: Wed, 28 Apr 2021 18:11:15 +0000
Message-ID: <121063.rc622423950@nixpkgs.nixlore.dev>
In-Reply-To: <121063.patch.77215825ded5@nixpkgs.nixlore.dev>
References: <121063@nixpkgs.nixlore.dev> <121063.patch.77215825ded5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121063#discussion_r622423950
X-GitHub-Login: zowoq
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

Why revert the change that we just merged in https://github.com/NixOS/nixpkgs/pull/120959?
