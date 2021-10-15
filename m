From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: changes for #140281
Date: Fri, 15 Oct 2021 19:05:37 +0000
Message-ID: <141100.rc730056830@nixpkgs.nixlore.dev>
In-Reply-To: <141100.patch.65930caffe78@nixpkgs.nixlore.dev>
References: <141100@nixpkgs.nixlore.dev> <141100.patch.65930caffe78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141100#discussion_r730056830
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -164,6 +164,16 @@ with lib.maintainers; {
>      scope = "Maintain Kodi and related packages.";
>    };
>  
> +  linux-kernel = {
> +    members = [

should @joachifm be added as well, since he is listed in the codeowners file:
https://github.com/NixOS/nixpkgs/blob/master/.github/CODEOWNERS#L158
