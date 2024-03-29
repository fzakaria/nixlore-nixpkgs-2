From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: fix environment.profiles using parameter expansion
Date: Fri, 29 Mar 2024 18:21:19 +0000
Message-ID: <260764.c2027573512@nixpkgs.nixlore.dev>
In-Reply-To: <260764@nixpkgs.nixlore.dev>
References: <260764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260764#issuecomment-2027573512
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-profile#profiles

Manual says profiles should be plural:

```
$XDG_STATE_HOME/nix/profiles for regular users
```

I only have a $XDG_STATE_HOME/nix/profiles is there a $XDG_STATE_HOME/nix/profile that I am missing?
