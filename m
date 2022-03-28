From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 16:17:45 +0000
Message-ID: <165978.rc836611524@nixpkgs.nixlore.dev>
In-Reply-To: <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836611524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -3,12 +3,19 @@
> [...]
>      };
>  
>    where
>  
>    - `members` is the list of maintainers belonging to the group,
>    - `scope` describes the scope of the group.
> +  - `shortName` short human-readable name
> +  - `featureFreezePing` will ping this team during the Feature Freeze announcements on releases (requires a `shortName`!)

> (requires a `shortName`!)

now always required
