From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Thu, 16 Dec 2021 13:51:48 +0000
Message-ID: <150898.c995836632@nixpkgs.nixlore.dev>
In-Reply-To: <150898@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#issuecomment-995836632
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test the update script these commands can be run beforehand to fake a version that needs a complete update.
```
sed -e 's/^ *rev =.*/rev = "f9f20f4af02aa06fe307b955ce2c8c496580bd8a";/' -i default.nix
sed -e 's/^ *version =.*/version = "0.0.0";/' -i lsquic.nix
```
