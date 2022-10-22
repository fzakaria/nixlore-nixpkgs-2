From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Sat, 22 Oct 2022 16:12:49 +0000
Message-ID: <195371.rc1002517849@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc1002210436@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc1002210436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1002517849
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  qtbase,
> +  json_c,
> +  wlroots,
> +  wayqt,
> +  wayland,
> +  pixman
> +}:

Some aspects of code style are not subjective. Diff noise for example (when you need to update unrelated lines to do your change somewhere else, adding a comma to the previous line for example). I'm sure many others exist.  
My argument isn't that Alejandra's style is somehow objectively perfect or anything like that, it's that thought was put into it and it's not merely different for the sake of being different as was claimed.

My "definitive argument" is not that you should let me do whatever I want, it's that there is no commonly-agreed style yet and therefore you shouldn't be mandating any.  
If you want to enforce a style (which I'd be 100% in support of), it needs to be defined and agreed upon first. RFCs are the place to do that however, not PR reviews.
