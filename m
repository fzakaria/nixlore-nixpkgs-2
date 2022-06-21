From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] conan: mark insecure
Date: Tue, 21 Jun 2022 17:09:35 +0000
Message-ID: <178400.c1162027931@nixpkgs.nixlore.dev>
In-Reply-To: <178400@nixpkgs.nixlore.dev>
References: <178400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178400#issuecomment-1162027931
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It doesn't look like https://github.com/NixOS/nixpkgs/pull/177450 will be backported.

For me personally I'd rather upgrade conan on nixos-22.05 (follow master) than to "fork" it on the release branch and manually backport (security) fixes for it.

Thoughts?

(Btw, conan is already broken on nixos-22.05 due to 764759283dde59447ddab13c855c63677d8390cb. (That patch doesn't apply on the version of pyjwt that conan overrides.)
