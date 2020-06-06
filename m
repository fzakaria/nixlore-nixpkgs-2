From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Sat, 06 Jun 2020 14:29:01 +0000
Message-ID: <89171.c640069849@nixpkgs.nixlore.dev>
In-Reply-To: <89171@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#issuecomment-640069849
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon two things:

- The build fails for aarch64 - so please use the `platforms` meta attribute to enable the build only for x86_64.
- Upstream has made it possible to use a system wide suitable `make install` command in https://github.com/ryukau/LV2Plugins/commit/b212bf218a5bef949d17ca8800ac3c67f2daf683 . Could you update the revision you are pulling and use `installTargets`? See https://nixos.org/nixpkgs/manual/#ssec-install-phase
