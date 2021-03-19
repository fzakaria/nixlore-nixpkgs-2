From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Fri, 19 Mar 2021 23:46:12 +0000
Message-ID: <115011.c803194565@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#issuecomment-803194565
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you use `format = "shards";` and then do the copying in the `postInstall` hook. You can use `install` instead of first creating a directory and then `cp`ing the file afterwards. Please also use a recent `shards` that supports the v2 format (crystal2nix now handles this correctly in v0.1.1).
