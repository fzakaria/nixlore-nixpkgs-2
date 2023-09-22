From: "ktrinh-anduril" <ktrinh-anduril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Fri, 22 Sep 2023 04:58:02 +0000
Message-ID: <251898.c1730802209@nixpkgs.nixlore.dev>
In-Reply-To: <251898@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#issuecomment-1730802209
X-GitHub-Login: ktrinh-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing! The dtbSource actually points to a directory that should contain dtb not dts since it's used as a base to apply dtb overlays on. So to test it, the directory should contain `dtbs/my-device-tree.dtb`, the output should contain the dtb that has overlays applied.
