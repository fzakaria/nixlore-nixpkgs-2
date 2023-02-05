From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Sun, 05 Feb 2023 02:00:21 +0000
Message-ID: <206742.c1416899103@nixpkgs.nixlore.dev>
In-Reply-To: <206742@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#issuecomment-1416899103
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien For downstream package sets which aim to target both the `nixos-unstable` and latest NixOS release channels (`nixos-22.11`), this means that for the time being, neither `checkInputs` or `nativeCheckInputs` works reliably on both (either resulting in an infinite recursion error, or no longer propagating check dependencies as it used to). Is there any reliable way to detect which one to use?
