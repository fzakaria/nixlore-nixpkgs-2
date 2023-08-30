From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Wed, 30 Aug 2023 08:20:55 +0000
Message-ID: <243390.c1698712589@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1698712589
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A semi-related question. The Home Manager CI recently started failing due to TOML files being generated with unexpected format. E.g. https://github.com/nix-community/home-manager/actions/runs/6020363476/job/16331559623#step:9:3849

Is that related to this or any similar PR? I was thinking to update the expected output in our tests but thought it would be nice to be able to point to the specific PR / commit that caused the change. Could you help me find the right one?
