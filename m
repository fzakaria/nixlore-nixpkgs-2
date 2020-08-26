From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos installer tests fail
Date: Wed, 26 Aug 2020 15:27:06 +0000
Message-ID: <96361.c680951313@nixpkgs.nixlore.dev>
In-Reply-To: <96361@nixpkgs.nixlore.dev>
References: <96361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96361#issuecomment-680951313
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM not having network access is not the real problem.  We occasionally get these errors on changes, but I can't remember the usual solution (how we ensure that the necessary dependencies are in store beforehand).
