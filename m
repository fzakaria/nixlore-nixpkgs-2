From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Mon, 01 Feb 2021 18:22:36 +0000
Message-ID: <110863.c771059544@nixpkgs.nixlore.dev>
In-Reply-To: <110863@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#issuecomment-771059544
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really think we need to keep both v1 and v2. The changes are relatively minor and therefore quite easy to work around in the nixos module.

Reworked the PR as a simple version update. Added cJSON to buildInputs.

@peterhoeg I haven't touched the nixos module, will you update `nixos/modules/services/networking/mosquitto.nix`?
