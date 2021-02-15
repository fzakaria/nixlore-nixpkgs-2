From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Mon, 15 Feb 2021 07:45:39 +0000
Message-ID: <107539.c779021501@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-779021501
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Package subsets (i.e. pythonPackages, haskellPackages)
>
>Most of these are generated package sets pulled from some external repository. They should all be migrated to separate repositories, 

Separated of corresponding language implementations, to maximise the fun of coordinating CI.

>perhaps in `nix-community`, and flake-ified. CI can then automate updates without requiring manual review.

Except for every language ecosystem I have heard about that applies various fix-ups manually on every large update

>Obviously this would need to wait until flakes are in Nix stable.
