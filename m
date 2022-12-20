From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glob-cpp: init at 0.0.1
Date: Tue, 20 Dec 2022 03:56:16 +0000
Message-ID: <206482.c1358808247@nixpkgs.nixlore.dev>
In-Reply-To: <206482@nixpkgs.nixlore.dev>
References: <206482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206482#issuecomment-1358808247
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* We cannot simply pass `-Hall` as the cmakeFlags
* The standalone binary requires an additional library; meaning that we have to do `fetchFromGitHub` it (https://github.com/p-ranav/glob/blob/b66732b0e72b3122e3552b6195ef3d64be08f35b/standalone/CMakeLists.txt#L13)

I don't have enough time to resolve these problems to accomplish adding tests. If anyone wants to do it just go ahead.
