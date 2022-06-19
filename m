From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: replace environmentFile with environmentFiles
Date: Sun, 19 Jun 2022 23:08:11 +0000
Message-ID: <178202.c1159827097@nixpkgs.nixlore.dev>
In-Reply-To: <178202@nixpkgs.nixlore.dev>
References: <178202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178202#issuecomment-1159827097
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant implementing the merge in the NixOS module

Uhm, concatenating the files, storing the result in `/run/wpa_supplicant` and passing that to `ext_password_backend`?
It's cleaner than patching wpa_supplicant or splicing the secrets, that's for sure.
