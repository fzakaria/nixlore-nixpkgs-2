From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 23:27:38 +0000
Message-ID: <107798.c751894941@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#issuecomment-751894941
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this PR is probably easier to review and get merged if I split it into a number of smaller ones

@cpcloud Not sure if it's easier/faster, as it'll require more roundtrips, and it won't allow people to see the entire plan at once as a single commit or multiple commits in a single PR would, but I'll try to review any approach you pick.

> 1. Use the systemd unit provided by upstream (well, the consul website) and move to dynamic user creation.
> 2. Replace the `ip` usage with `go-sockaddr` templates.
> 3. Deprecate `extraConfig(Files)?` in favor of `settings(Files)?`
> 4. Remove the interface config altogether.
> 5. Optionally remove the directory usage (I personally don't mind keeping that)

Do you want to do the release notes at the end or also add them step by step (just so I know whether I should check for them in the individual PRs)?
