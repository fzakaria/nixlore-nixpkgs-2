From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-minimock: init at 3.0.8
Date: Fri, 25 Dec 2020 03:48:33 +0000
Message-ID: <107509.rc548792776@nixpkgs.nixlore.dev>
In-Reply-To: <107509.rc548744404@nixpkgs.nixlore.dev>
References: <107509@nixpkgs.nixlore.dev> <107509.rc548744404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107509#discussion_r548792776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8573,6 +8573,12 @@
>      githubId = 1040871;
>      name = "Mathis Antony";
>    };
> +  svrana = {

> Should I remove the maintainer line from go-minimock as well?

No, please keep it.

> or just keep as a string?

That should fail ofborg.

> maintainer PR here

You can add that commit to here. The only important part is to make it a separate commit. A new PR is not necessary.
