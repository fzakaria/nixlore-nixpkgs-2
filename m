From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sat, 21 Nov 2020 14:27:44 +0000
Message-ID: <103997.c731586856@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-731586856
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned Nix does not utilize this information. Thus, changing this only makes sense if there are any other good reasons for it.

Support for `pname` and `version` was originally merged in efca8b4b97cab7653cc369973fb6267d160c494a without any consensus on the topic (https://github.com/NixOS/rfcs/pull/35). The separation between `pname` and `version` already existed in the Python builder, however, as I [commented](https://github.com/NixOS/rfcs/pull/35#issuecomment-426359386) before

> I'm of the opinion version should not actually be an attribute of the derivation but instead of the source.
