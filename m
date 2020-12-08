From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 97: nextcloud-19.0.4: 2 advisories [8.1]
Date: Tue, 08 Dec 2020 09:37:17 +0000
Message-ID: <106212.c740504233@nixpkgs.nixlore.dev>
In-Reply-To: <106212@nixpkgs.nixlore.dev>
References: <106212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106212#issuecomment-740504233
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream gives the following advisory: https://nextcloud.com/security/advisory/?id=NC-SA-2020-040

> It is recommended that the Nextcloud Server is upgraded to 20.0.0.

If there will be no patch for 19.x I think it would be best to mark `nextcloud19` as [insecure (like for version 18.x](https://github.com/NixOS/nixpkgs/blob/nixos-20.09-small/pkgs/servers/nextcloud/default.nix#L42) in both 20.09 and unstable.
