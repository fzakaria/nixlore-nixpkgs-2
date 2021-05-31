From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "release.nix: add aarch64-darwin as a supportedSystem"
Date: Mon, 31 May 2021 12:17:29 +0000
Message-ID: <125076.c851451396@nixpkgs.nixlore.dev>
In-Reply-To: <125076@nixpkgs.nixlore.dev>
References: <125076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125076#issuecomment-851451396
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main advantage of separate jobset should be... that nothing else should be really blocked if the aarch64-darwin builders get overwhelmed?  EDIT: + perhaps unexpected risks like that evaluation problem.
