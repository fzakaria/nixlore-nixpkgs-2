From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 13:00:59 +0000
Message-ID: <165978.rc836403882@nixpkgs.nixlore.dev>
In-Reply-To: <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836403882
X-GitHub-Login: Mic92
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

Not sure where the Release engineer came from.
```suggestion
      mic92 # Release editor
```
