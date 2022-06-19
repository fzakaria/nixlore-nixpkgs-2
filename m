From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: replace environmentFile with environmentFiles
Date: Sun, 19 Jun 2022 18:34:54 +0000
Message-ID: <178202.c1159789863@nixpkgs.nixlore.dev>
In-Reply-To: <178202@nixpkgs.nixlore.dev>
References: <178202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178202#issuecomment-1159789863
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That option can only be used with a single file, right? I would really like to support multiple files since it makes network configs composable. Perhaps we could add a feature to merge multiple password files into one to pass to `ext_password_backend`. On the other hand, I think I could implement that feature within my config if you don't think it belongs in this module.
