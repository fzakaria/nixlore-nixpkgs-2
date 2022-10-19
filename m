From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.virtualenv fails to build because of dependency on freezegun-1.2.2 not supported for python 2.7
Date: Wed, 19 Oct 2022 19:44:40 +0000
Message-ID: <196784.c1284491839@nixpkgs.nixlore.dev>
In-Reply-To: <196784@nixpkgs.nixlore.dev>
References: <196784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196784#issuecomment-1284491839
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, but why is it required ? If I understand correctly it's used for testing? I didn't ask nix to install this library, I asked for virtualenv from the python 2 package set. 
If freezegun is indeed functionally required to build virtualenv for python 2, can't it be frozen to a previous version that supports python 2?

Or in other words, is there a way to get a working python 2 environment with virtualenv support through nix?
