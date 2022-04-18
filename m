From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: fix tomlkit output
Date: Mon, 18 Apr 2022 07:27:08 +0000
Message-ID: <169171.c1101175912@nixpkgs.nixlore.dev>
In-Reply-To: <169171@nixpkgs.nixlore.dev>
References: <169171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169171#issuecomment-1101175912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the design of these tests is ideal.  The formats just aren't meant for byte-exact equality.
