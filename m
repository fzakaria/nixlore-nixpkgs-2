From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager can't use zpool for storage(cant refresh volume list)
Date: Sun, 07 Aug 2022 11:10:22 +0000
Message-ID: <169387.c1207383730@nixpkgs.nixlore.dev>
In-Reply-To: <169387@nixpkgs.nixlore.dev>
References: <169387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169387#issuecomment-1207383730
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see that this PR was backported. Generally it's that master PRs get a label (so that a Backport is then created by the bot). I also don't find the change on the package  https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/libraries/libvirt/default.nix#L99 . So on my opinion it was not applied to 22.05. You could override the package with the change and use that version as overlay or own package or mix with unstable to confirm if it also fixes your issue. 
If it's fixed then, it's the same issue, if it's not fixed afterwards it's likely something else

Edit: fixed wrong link
