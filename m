From: "AlekSi" <AlekSi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.7.1 -> 0.9.0
Date: Mon, 02 Jan 2023 16:31:36 +0000
Message-ID: <202559.c1369078505@nixpkgs.nixlore.dev>
In-Reply-To: <202559@nixpkgs.nixlore.dev>
References: <202559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202559#issuecomment-1369078505
X-GitHub-Login: AlekSi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dit7ya Sorry for the long delay. We added basic documentation for packagers [there](https://github.com/FerretDB/FerretDB#building-and-packaging) and a bit more information about files needed for build and Go build tags [there](https://pkg.go.dev/github.com/FerretDB/FerretDB/build/version).

I think it is fine to use `buildGoModule` for now, but in the future, it would be better to use our recommended approach (`task build-release`).

That PR should be updated to use newer SHA256 hashes. Also, is it possible to have a "test script" to ensure the build succeeds? Running `ferretdb --version` should be enough, I think.
