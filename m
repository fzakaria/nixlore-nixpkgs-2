From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Sat, 20 Feb 2021 09:47:12 +0000
Message-ID: <94073.c782596885@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-782596885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since both unstable and latest stable NixOS use the same fontconfig.

If you see issues, make sure you are not still using any apps from NixOS < 20.09 (if you use channels update them in both your user profile and root, if applicable, and remove and re-add stuff installed by `nix-env` to be sure). Also try removing `~/.cache/fontconfig`.
