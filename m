From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: don't enable modules for excludePackages
Date: Fri, 02 Oct 2020 04:25:50 +0000
Message-ID: <98510.r500854143@nixpkgs.nixlore.dev>
In-Reply-To: <98510@nixpkgs.nixlore.dev>
References: <98510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98510#pullrequestreview-500854143
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested in a gnome vm with
```
environment.gnome3.excludePackages = [
  pkgs.gnome3.geary
];
```

and verified that geary wasn't included in the installed system.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
