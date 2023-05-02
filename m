From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: 3.0.8 -> 3.1.0
Date: Tue, 02 May 2023 12:15:11 +0000
Message-ID: <221206.c1531368232@nixpkgs.nixlore.dev>
In-Reply-To: <221206@nixpkgs.nixlore.dev>
References: <221206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221206#issuecomment-1531368232
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't think we should stick with it.

Agreed, there shouldn't be a need for both 3.0 and 3.1.

> Well, ibm-sw-tpm2 fails to build, which is an issue since systemd depend on it through tpm2-tss.

The failure seems to be with `ibm-sw-tpm2` not being updated to understand the newer openssl version. Please see (https://github.com/kgoldman/ibmswtpm2/commit/15501bf4973d334ca9420fa2fb0f0fe1800871e0) and any relevant Nixpkgs bump.
