From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: init at 97.0-2
Date: Mon, 20 Dec 2021 20:23:08 +0000
Message-ID: <151439.c998243623@nixpkgs.nixlore.dev>
In-Reply-To: <151439@nixpkgs.nixlore.dev>
References: <151439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151439#issuecomment-998243623
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what this error means.

```error: cannot read '/build/store/ys0zw3d95amfhzmafv15v3xp3cmlxgxi-source/distribution/policies.json', since path '/build/store/5lqaz3dri6hfnpiwr18w7ggglmgcgpxx-source.drv' is not valid```

It does reproduce on my system when running the `nix-env` command from the release checks script. It builds fine with `nix-build` though.
