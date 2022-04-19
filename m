From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphic Tablet VEIKK Linux Driver
Date: Tue, 19 Apr 2022 23:14:41 +0000
Message-ID: <90581.c1103251319@nixpkgs.nixlore.dev>
In-Reply-To: <90581@nixpkgs.nixlore.dev>
References: <90581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90581#issuecomment-1103251319
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node however that is seems to be unable to save the settings... The problem is that it tries to write in `/nix/store/.../opt/vktablet/conf/usr/A30.xml` which is read-only for now.
