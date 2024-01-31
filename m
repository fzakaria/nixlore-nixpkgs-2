From: "averagebit" <averagebit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Wed, 31 Jan 2024 02:01:10 +0000
Message-ID: <121121.c1918232797@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-1918232797
X-GitHub-Login: averagebit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same issue recently.

Adding `pcscliteWithPolkit.out` to `environment.systemPackages` resolved it for me on unstable.
