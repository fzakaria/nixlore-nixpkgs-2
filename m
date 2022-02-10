From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget2nix: init at unstable-2022-02-08
Date: Thu, 10 Feb 2022 02:04:51 +0000
Message-ID: <158739.c1034413389@nixpkgs.nixlore.dev>
In-Reply-To: <158739@nixpkgs.nixlore.dev>
References: <158739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158739#issuecomment-1034413389
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is only when building the passthru.fetch-deps script, which isn't built when building the package as far as I know? (I may be wrong though, please correct me if so.)

It isn't, only if you build the passthru script. That's something quite a few packages use though, and I plan on switching over the packages with a custom implementation in the future as well. It wouldn't be a huge issue if it were to depend on rust since it's only used when updating a package, but i think for something widely used like this it's nice to have as little dependencies as possible.
