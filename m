From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seer: init at 1.7
Date: Sat, 16 Jul 2022 02:01:33 +0000
Message-ID: <181470.rc922610277@nixpkgs.nixlore.dev>
In-Reply-To: <181470.patch.2ba6470a2b4c@nixpkgs.nixlore.dev>
References: <181470@nixpkgs.nixlore.dev> <181470.patch.2ba6470a2b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181470#discussion_r922610277
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4337,6 +4337,15 @@
>      githubId = 405105;
>      name = "Dustin Frisch";
>    };
> +  foolnotion = {

Now squash the commits, creating only two:
- one for maintainers list (keep it)
- other for the package itself
