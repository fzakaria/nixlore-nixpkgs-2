From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] k3s_1_23: remove; k3s_1_24: remove; k3s_1_25: remove
Date: Sun, 02 Apr 2023 04:26:05 +0000
Message-ID: <222604.c1493220209@nixpkgs.nixlore.dev>
In-Reply-To: <222604@nixpkgs.nixlore.dev>
References: <222604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222604#issuecomment-1493220209
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt based on #224122 closing this, I think it's best to leave this one closed.

I'll pick this up and carry it forward as separate PRs (as time allows, should be in the next couple days!), and I'll ping you on those PRs to make sure it all still makes sense to you.
Thanks for the guidance here so far!

My current action items here (which will be each their own PRs)

- [x] Remove 1_23, it's not supported upstream (https://github.com/NixOS/nixpkgs/pull/224478)
- [ ] Document the reasoning for how k3s is versioned (as discussed above), and modify whatever release-process checkboxes I can find to make sure this happens appropriately.

I've got a separate action item to make it so maintaining multiple k3s versions requires only one `default.nix` + a generated `versions.json` file rather than duplicated `default.nix` files, but that one isn't new, and I can't promise I'll get to it anytime soon.
