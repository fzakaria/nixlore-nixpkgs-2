From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add tzdata as dependency and set tzdir env var
Date: Mon, 07 Nov 2022 11:28:48 +0000
Message-ID: <199163.c1305470210@nixpkgs.nixlore.dev>
In-Reply-To: <199163@nixpkgs.nixlore.dev>
References: <199163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199163#issuecomment-1305470210
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nixpkgs on a non-NixOS system. I could setup the environment so that nix emacs looks into the host zoneinfo but that would break isolation and would mean Nix emacs has to have same version of zoneinfo as host. That would not be end of the world... but if tzdata package is already in nixpkgs seems cleaner to use the version properly declared in Nix?
