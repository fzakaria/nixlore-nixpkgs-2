From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jira_cli: mark as broken
Date: Mon, 27 Feb 2023 16:19:31 +0000
Message-ID: <218613.rc1118975518@nixpkgs.nixlore.dev>
In-Reply-To: <218613.patch.6c4c6f731252@nixpkgs.nixlore.dev>
References: <218613@nixpkgs.nixlore.dev> <218613.patch.6c4c6f731252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218613#discussion_r1118975518
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jira_cli/default.nix b/pkgs/development/tools/jira_cli/default.nix
> @@ -28,5 +28,9 @@ in
>        homepage = "https://github.com/alisaifee/jira-cli";
>        maintainers = with maintainers; [ nyarly ];
>        license = licenses.mit;
> +      # Project is unmaintained
> +      # https://github.com/alisaifee/jira-cli#this-project-needs-a-new-owner
> +      # Requires suds-jurko which was removed (due to the usage of use_2to3)
> +      broken = true;

Would be nice to include a comment with current date.
