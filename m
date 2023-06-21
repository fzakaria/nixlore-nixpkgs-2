From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: s/buildFHSEnvChroot/buildFHSEnv/
Date: Wed, 21 Jun 2023 18:11:43 +0000
Message-ID: <229294.c1601345036@nixpkgs.nixlore.dev>
In-Reply-To: <229294@nixpkgs.nixlore.dev>
References: <229294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229294#issuecomment-1601345036
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Horizon seems to work in bubblewrap if `unshareIpc = false` is set.
ref: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1596174224

Have only tested basic login so far. Not usb passthrough, audio/video, smartcards, etc
