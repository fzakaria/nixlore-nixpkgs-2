From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Wed, 02 Nov 2022 19:04:31 +0000
Message-ID: <186570.c1301089917@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1301089917
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Conan doesn't seem to generate a lockfile or have a way to export the list of required downloads

yes, we would need [dynamic analysis](https://github.com/milahu/conan2nix) just to get a list of URLs.
or capture all http requests and run an http proxy in the sandbox

limitation: on build time, conanfile.py can fetch different URLs, for example on a different platform
