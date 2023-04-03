From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] team-list: add cuda team
Date: Mon, 03 Apr 2023 15:11:23 +0000
Message-ID: <224358.rc1156100487@nixpkgs.nixlore.dev>
In-Reply-To: <224358.rc1155300695@nixpkgs.nixlore.dev>
References: <224358@nixpkgs.nixlore.dev> <224358.rc1155300695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224358#discussion_r1156100487
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -149,6 +149,19 @@ with lib.maintainers; {
> [...]
>  
> +  cuda = {
> +    members = [
> +      cigrainger
> +      connorbaker
> +      knedlsepp
> +      samuela
> +      SomeoneSerge

Better: let them be added in further PR if they miss the first PR.
