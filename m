From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Fri, 28 Oct 2022 23:21:03 +0000
Message-ID: <197185.rc1008574596@nixpkgs.nixlore.dev>
In-Reply-To: <197185.rc1006478239@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.rc1006478239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1008574596
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
> @@ -1,14 +1,14 @@
>  #!/usr/bin/env node

I just used the `yarn format` script in the package.json. I completely agree, I don't really care what the code style is, as long as it's encoded into a format command and enforced so the code looks good and you don't have to think about it.
