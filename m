From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.cc-by-nd-30: Specify redistributable = true
Date: Sun, 04 Dec 2022 19:06:54 +0000
Message-ID: <203109.c1336493421@nixpkgs.nixlore.dev>
In-Reply-To: <203109@nixpkgs.nixlore.dev>
References: <203109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203109#issuecomment-1336493421
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has to be decided on a per-derivation basis. Maybe we need meta.redistributable for that purpose.

The Nixpkgs manual suggests that derivations that pagkages unmodified-distribution-only softwares using `patchelf` should specify `meta.license = licenses.unfree` instead of `meta.license = licenses.unfreeRedistributable`, but such instruction predates the introduction of the `licenses.<name>.redistributable` attributes and probably needs to be updated.
