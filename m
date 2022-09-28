From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: Add wordpressPackages
Date: Wed, 28 Sep 2022 11:56:18 +0000
Message-ID: <173622.c1260795700@nixpkgs.nixlore.dev>
In-Reply-To: <173622@nixpkgs.nixlore.dev>
References: <173622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173622#issuecomment-1260795700
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @dasJ @ajs124 @SlothOfAnarchy Thank you for your work on wp4nix. I would like to integrate Wordpress packaging into NixOS using the approach in this PR.

I would like to use the generated plugins, themes and language packages using your upstream Nix expression https://github.com/NixOS/nixpkgs/pull/173622/files#diff-e90349d673d80a4089a94ec946a314282f197cb3d431436a633ecd203fab0c8a
```
services.wordpress.sites."localhost" = {
  virtualHost.adminAddr = "hello@example.org";
  plugins = [ pkgs.wordpressPackages.plugins.wp-statistics ];
};
```

Unfortunately it currently fails
```
error: value is a function while a set was expected
```

Do you remember what was the right way to get this integrated?
