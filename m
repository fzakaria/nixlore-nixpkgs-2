From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip3: init at 1.1.3
Date: Mon, 23 May 2022 05:47:01 +0000
Message-ID: <173709.c1134208114@nixpkgs.nixlore.dev>
In-Reply-To: <173709@nixpkgs.nixlore.dev>
References: <173709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173709#issuecomment-1134208114
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest `--disable-arch-native` configure flag, as `-march=native` isn't suitable for defaults in (official) nixpkgs.
