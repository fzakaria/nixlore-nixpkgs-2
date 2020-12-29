From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Tue, 29 Dec 2020 19:08:48 +0000
Message-ID: <107834.c752208683@nixpkgs.nixlore.dev>
In-Reply-To: <107834@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#issuecomment-752208683
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the `fish-foreign-env` package was installing the scripts outside of the standard `vendor_functions.d` directory.
I modified the package (now `fishPlugins.foreign-env`) and the module accordingly and everything is correctly loaded now.

This is however a breaking change. Should I remove the package alias?
