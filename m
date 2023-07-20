From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: update to 0.1.62, disable autoupdate
Date: Thu, 20 Jul 2023 17:02:38 +0000
Message-ID: <244494.c1644278005@nixpkgs.nixlore.dev>
In-Reply-To: <244494@nixpkgs.nixlore.dev>
References: <244494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244494#issuecomment-1644278005
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the policy is for backporting to stable (e.g. nixos-23.05)... usually version numbers are fixed for those channels, and only patches are backported. Since flyctl's major version is 0, I think that means these version bumps are considered minor version bumps?
