From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] cachix: 1.1 -> 1.3.1
Date: Sat, 18 Mar 2023 12:42:22 +0000
Message-ID: <221167.c1474840627@nixpkgs.nixlore.dev>
In-Reply-To: <221167@nixpkgs.nixlore.dev>
References: <221167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221167#issuecomment-1474840627
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the functional tests for https://github.com/risicle/nix-build-task that are failing, though I don't expect you to decipher them because concourse ci is a little obscure in nix circles and the tests do some Funny Stuff to check the cachix integration is working as intended. https://github.com/risicle/nix-build-task/blob/master/ci/build.yml#L655

(also there isn't a publicly visible place you can see the failure, this is on a private concourse instance)
