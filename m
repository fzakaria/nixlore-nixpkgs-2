From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: take fetchcvs from buildPackages to fix eval
Date: Wed, 14 Apr 2021 15:21:20 +0000
Message-ID: <119430.c819603003@nixpkgs.nixlore.dev>
In-Reply-To: <119430@nixpkgs.nixlore.dev>
References: <119430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119430#issuecomment-819603003
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sort of thing is supposed not to matter, because openssl is a native build input to the fetcher so it will not be the netbsd `cc` getting inspected, but I've found due to the demonic behavior of splicing things like this often do anyways, so this is a find workaround. Thanks!
