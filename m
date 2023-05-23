From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: fix gst_all_1.gst_plugins_good
Date: Tue, 23 May 2023 13:20:44 +0000
Message-ID: <231185.c1559336531@nixpkgs.nixlore.dev>
In-Reply-To: <231185@nixpkgs.nixlore.dev>
References: <231185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231185#issuecomment-1559336531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be tested by creating a nixosConfiguration which has ``environment.noXLibs = true`` and then by building ``nixosConfiguration.$NAME.pkgs.gst_all_1.gst_plugins_good``
