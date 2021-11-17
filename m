From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: set PYTHONPATH before launching command
Date: Wed, 17 Nov 2021 15:00:46 +0000
Message-ID: <146290.c971664188@nixpkgs.nixlore.dev>
In-Reply-To: <146290@nixpkgs.nixlore.dev>
References: <146290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146290#issuecomment-971664188
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this, and it had no effect on the error. However, I'm new to working with branches and trying other people's commits, so **I may be doing something wrong**. Here's what I did:

```
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
git remote update origin
git checkout -b local 931ab058daa

```
Next, I copied the `pkgs/applications/window-managers/qtile/default.nix` in your PR, replacing the one in my repo. **I assume there's a smarter way to do this?**

Finally...
`nixos-rebuild switch --upgrade -I nixpkgs=/home/amy/nixpkgs`
