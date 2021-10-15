From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: changes for #140281
Date: Fri, 15 Oct 2021 21:49:50 +0000
Message-ID: <141100.rc730142223@nixpkgs.nixlore.dev>
In-Reply-To: <141100.rc730056830@nixpkgs.nixlore.dev>
References: <141100@nixpkgs.nixlore.dev> <141100.rc730056830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141100#discussion_r730142223
X-GitHub-Login: Ma27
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

I'd rather not add people without their permission. NeQuissimus approved, and Alyssa gave her OK in #140281, so unless @joachifm explicitly states that they want to be a part of this team, I'd leave them out for now.

Right now I'm waiting for @TredwellGit to approve (and some reviews for the changes themselves are also quite good).

I'll resolve the merge conflict this weekend, first I'll have to take care of the Kernel backports that I procrastinated over the last week :D
