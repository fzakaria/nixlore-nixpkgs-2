From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yarn2nix: use sha512 by default
Date: Fri, 10 Dec 2021 08:05:13 +0000
Message-ID: <149834.c990716866@nixpkgs.nixlore.dev>
In-Reply-To: <149834@nixpkgs.nixlore.dev>
References: <149834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149834#issuecomment-990716866
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resolved field always uses sha1, so some parts of this change don't make sense. With #119522 we should already use sha512 most of the time?

Please also consider and test the IFD-mode of yarn2nix where we have to use what's in the yarn.lock file.
