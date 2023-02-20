From: "0xSbock" <0xSbock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 5.1.1 -> 5.3.1
Date: Mon, 20 Feb 2023 17:26:28 +0000
Message-ID: <217329.c1437349310@nixpkgs.nixlore.dev>
In-Reply-To: <217329@nixpkgs.nixlore.dev>
References: <217329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217329#issuecomment-1437349310
X-GitHub-Login: 0xSbock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need to add 20k lines of vendored things?

First of all thanks for the quick review! :)
As this is my first PR on `nixpkgs` i didn't want to change that much of the of the already provided package.
I will delete `./yarn.lock` as we can use the file provided by the upstream source.
After looking at other packages in `nixpkgs` which are using `mkYarnPackage`, deleting `yarn.nix` should work as well as long as the upstream `yarn.lock` file is present.
I don't see how i could get rid of `gemset.nix` and though :/
