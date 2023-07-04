From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: remove package and module on upstream maintainer request
Date: Tue, 04 Jul 2023 14:12:26 +0000
Message-ID: <241462.rc1252083589@nixpkgs.nixlore.dev>
In-Reply-To: <241462.patch.d35df28f6520@nixpkgs.nixlore.dev>
References: <241462@nixpkgs.nixlore.dev> <241462.patch.d35df28f6520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241462#discussion_r1252083589
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -50,6 +50,8 @@
>  
>  - `util-linux` is now supported on Darwin and is no longer an alias to `unixtools`. Use the `unixtools.util-linux` package for access to the Apple variants of the utilities.
>  
> +- `services.ddclient` has been removed on the request of the upstream maintainer because it is unmaintained and has bugs. Please switch to a different software like inadyn.

Can you mention knsupdate too please?
