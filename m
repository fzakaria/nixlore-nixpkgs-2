From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 13:19:34 +0000
Message-ID: <165978.rc836421783@nixpkgs.nixlore.dev>
In-Reply-To: <165978.rc836403882@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.rc836403882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836421783
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -267,6 +485,35 @@ with lib.maintainers; {
>      scope = "Maintain Red Code Labs related packages and modules.";
>    };
>  
> +  release = {
> +    members = [
> +      mic92 # Release Engineer

From my memory probably… I removed all users in this team and switched to the GitHub team so we don't need to update this for every release (not pushed yet) ;)
