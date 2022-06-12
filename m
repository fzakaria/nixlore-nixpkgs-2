From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] nixUnstable: switch to the latest release
Date: Sun, 12 Jun 2022 08:54:48 +0000
Message-ID: <177377.c1153106013@nixpkgs.nixlore.dev>
In-Reply-To: <177377@nixpkgs.nixlore.dev>
References: <177377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177377#issuecomment-1153106013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we really should backport newer versions into stable NixOS, without switching the defaults.  That way people can use it more easily; even without flakes, e.g. simply `nix.package = pkgs.nixVersions.foo;`
