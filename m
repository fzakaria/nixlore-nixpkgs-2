From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Thu, 01 Jun 2023 07:32:09 +0000
Message-ID: <235041.c1571509495@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1571509495
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The expressions for the new packages don't have anything to abstract (e.g. common dependency, common source repo), so it seems natural for them to be directly in all-packages.nix. I don't see an obvious precedent for using a namespace like that.

To me, it looks kind of similar to pythonPackages.* or jetbrains.* . All this tools are dependent on a particular technology (dotnet-sdk), and can be distinguished by this property.
