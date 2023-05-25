From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Thu, 25 May 2023 07:03:46 +0000
Message-ID: <233506.r1443212829@nixpkgs.nixlore.dev>
In-Reply-To: <233506@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#pullrequestreview-1443212829
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I meant that we can swap out `stdenv` for `stdenv_32bit` entirely, and omit the references to `gcc_multi` and `nativeBuildInputs`. While we're at it, we should leave a comment explaining why we have to use `stdenv_32bit`.

Kind of like https://github.com/nixos/nixpkgs/blob/master/pkgs/tools/misc/loadlibrary/default.nix

It still needs to be viewed by someone with commit privileges (I'm new to nixpkgs too).
