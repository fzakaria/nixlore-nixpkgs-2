From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Tue, 26 Jan 2021 20:18:06 +0000
Message-ID: <110813.c767802052@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-767802052
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm the weird thing is, I just have successfully built `zigbee2mqtt` locally.

Also, the following evaluation:

```bash
nix-env -f . -qaP --xml --out-path --show-trace
```

works for me.

Hmm indeed I get a stack stackoverflow/infinite recursion when I run:

```bash
nix-review wip
```
