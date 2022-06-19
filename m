From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: replace environmentFile with environmentFiles
Date: Sun, 19 Jun 2022 06:44:08 +0000
Message-ID: <178202.c1159630266@nixpkgs.nixlore.dev>
In-Reply-To: <178202@nixpkgs.nixlore.dev>
References: <178202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178202#issuecomment-1159630266
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'd rather not do this. The reason is the latest wpa_supplicant version comes with a `ext_password_backend` option that does exactly what we're doing in the NixOS module, but with less duct tape (and probably security issues). I was planning on writing a PR to replace the `environmentFile`+splicing with a simple option to that maps to that one.
