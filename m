From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshportal: init at 1.18.5
Date: Wed, 19 Jan 2022 08:27:56 +0000
Message-ID: <154324.c1016196174@nixpkgs.nixlore.dev>
In-Reply-To: <154324@nixpkgs.nixlore.dev>
References: <154324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154324#issuecomment-1016196174
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses the `buildGoModule` infra with `vendorSha256`, so dependencies are pinned. Hydra (or any other system with the sandbox set to active) would otherwise fail.
