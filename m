From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifiedpush-common-proxies: 1.0.0 -> 1.1.0
Date: Tue, 07 Dec 2021 21:06:20 +0000
Message-ID: <147078.c988263434@nixpkgs.nixlore.dev>
In-Reply-To: <147078@nixpkgs.nixlore.dev>
References: <147078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147078#issuecomment-988263434
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It doesn't build when `sandox = true`
- It builds with `sanbox = false` (the default for darwin as I understand)

I don't think many darwin users have the sandbox enabled, so I guess it's ok to merge.

I am not sure what's the configuration on Hydra, that's why I commented that it fails to build with sandbox enabled.
