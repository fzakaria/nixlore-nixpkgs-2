From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # pkgs broken and overlay without effect
Date: Fri, 08 Jan 2021 18:52:05 +0000
Message-ID: <108773.c756934699@nixpkgs.nixlore.dev>
In-Reply-To: <108773@nixpkgs.nixlore.dev>
References: <108773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108773#issuecomment-756934699
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's because your override is incorrect. You need to pass `self = python38Full;`. Check the Nixpkgs manual Python section. Closing this.
