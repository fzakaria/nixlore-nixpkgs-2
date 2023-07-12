From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 12 Jul 2023 09:01:17 +0000
Message-ID: <225513.c1632124214@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1632124214
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put it this way: could you outline the exact `Project.toml`/`Manifest.toml` workflow you have in mind, including the API you'd like to see on the Nixpkgs side?

Even the fine details would be good to think through, such as: are you going to create Nix files in the Julia project? Or perhaps pass the `.toml` files to a big `nix run` expression somehow?
