From: "NeoTheFox" <NeoTheFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Thu, 11 Feb 2021 14:47:39 +0000
Message-ID: <101604.c777514431@nixpkgs.nixlore.dev>
In-Reply-To: <101604@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#issuecomment-777514431
X-GitHub-Login: NeoTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think that this is not disruptive/overreaching. Since fscrypt-experimental exists in the repos and provides the required PAM module not having a way to enable it without resorting to hacks seems incomplete to me. After all this only adds a few lines of text to the config just to enable the functionality that's already there.
