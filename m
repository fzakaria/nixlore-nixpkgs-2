From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not play nice in a check derviation
Date: Tue, 25 Mar 2025 08:23:03 +0000
Message-ID: <202614.c2750454233@nixpkgs.nixlore.dev>
In-Reply-To: <202614@nixpkgs.nixlore.dev>
References: <202614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202614#issuecomment-2750454233
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah, as feared the rabbit hole goes one deeper, since `golangci-lint` basically needs access to the same vendor directory that `buildGoModule` uses. how did you get this working on sops-nix?

I override the original package that was used for `buildGoModule`.
