From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update powerpc64le bootstrap-files
Date: Thu, 25 Aug 2022 05:17:38 +0000
Message-ID: <185182.c1226786665@nixpkgs.nixlore.dev>
In-Reply-To: <185182@nixpkgs.nixlore.dev>
References: <185182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185182#issuecomment-1226786665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please verify and confirm that this PR is ready to be merged

YES, it is ready!  From a machine with an empty `/nix/store`:

```
git clone https://github.com/NixOS/nixpkgs/
git fetch https://github.com/NixOS/nixpkgs/ pull/185182/head
git cherry-pick FETCH_HEAD
nix build -f . --option trusted-public-keys "" -L stdenv 
```

> and I'll do it :)

Please merge this PR.

Thank you so much!
