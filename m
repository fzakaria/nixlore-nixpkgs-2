From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-hcloud: init at 1.20.4
Date: Sun, 09 Feb 2025 19:11:32 +0000
Message-ID: <257331.c2646537678@nixpkgs.nixlore.dev>
In-Reply-To: <257331@nixpkgs.nixlore.dev>
References: <257331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257331#issuecomment-2646537678
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it expected that the python package is marked broken?

Yes, it’s actually `python312Packages.pulumi` that’s marked as broken because Nixpkgs defaults to protobuf5 and Pulumi requires protobuf4 (see also https://github.com/NixOS/nixpkgs/issues/351751#issuecomment-2462163436).
