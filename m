From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Wed, 26 Oct 2022 19:13:06 +0000
Message-ID: <197185.c1292505524@nixpkgs.nixlore.dev>
In-Reply-To: <197185@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#issuecomment-1292505524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Direct ping is fine.

Diff looks okay. I wonder if it is always true that the better hash is always last, I was able to find a fixture where the opposite occurs: https://github.com/yarnpkg/yarn/blob/3119382885ea373d3c13d6a846de743eca8c914b/__tests__/fixtures/install/install-update-auth-combined-sha1-sha512/yarn.lock#L8
I am not sure if it makes sense to implement but might be a good idea for https://github.com/NixOS/nixpkgs/issues/77238.

The commits should also follow the `prefix: message` structure, and the full explanation should be contained in the commit message. GitHub might not be here forever so it is always good idea to include as much context into VCS as practical.
