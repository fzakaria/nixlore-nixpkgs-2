From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Tue, 08 Feb 2022 15:54:50 +0000
Message-ID: <143134.c1032763113@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1032763113
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi I'd like to remove the `package` option, as I did in 936819a10770e82678e271beb768438fb3cbd960.

The general consensus seems to me that a package option is only added if there is an alternative implementation available in Nixpkgs. Otherwise it's cleaner to override the package in an overlay imho.
