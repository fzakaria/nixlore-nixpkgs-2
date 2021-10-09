From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: changes for #140281
Date: Sat, 09 Oct 2021 13:10:07 +0000
Message-ID: <141100.rc725485985@nixpkgs.nixlore.dev>
In-Reply-To: <141100.patch.65930caffe78@nixpkgs.nixlore.dev>
References: <141100@nixpkgs.nixlore.dev> <141100.patch.65930caffe78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141100#discussion_r725485985
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -164,6 +164,17 @@ with lib.maintainers; {
>      scope = "Maintain Kodi and related packages.";
>    };
>  
> +  linux-kernel = {
> +    members = [
> +      TredwellGit
> +      hexa

I started reviewing kernel updates when @NeQuissimus started using pull requests, so there would be some feedback. Now that there is a group of people that takes care of this I'd rather not join as I'm quite involved in other packages already.

Sorry for not getting back to your earlier on that!
