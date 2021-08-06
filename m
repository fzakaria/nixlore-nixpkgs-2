From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Fri, 06 Aug 2021 00:06:37 +0000
Message-ID: <103997.c893905237@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-893905237
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last open PR was merged.

Now we can wait until it is merged from staging to master ([status](https://nixpk.gs/pr-tracker.html?pr=132359)) and then check if anything is left.

Then Nix can get changed to actually use this values, e.g. for the `packages.json` which is used by Repology.

Thanks to everyone involved!
