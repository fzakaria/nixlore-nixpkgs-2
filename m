From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: Add swayfx-wrapped
Date: Fri, 03 Nov 2023 00:44:09 +0000
Message-ID: <234243.r1711478898@nixpkgs.nixlore.dev>
In-Reply-To: <234243@nixpkgs.nixlore.dev>
References: <234243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234243#pullrequestreview-1711478898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've used just the unwrapped package for a couple weeks with

```nix
programs.sway = {
  enable = true;
  package = pkgs.sway.override { sway-unwrapped = pkgs.swayfx-unwrapped; };
};
```

Works well, and the args make sense. Approving outside of the following nits.

(Side note, fwiw I disagree on making changes to the sway module, but that's not necessarily relevant to this PR.)

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
