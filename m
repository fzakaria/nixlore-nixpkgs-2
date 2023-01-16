From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Mon, 16 Jan 2023 00:20:56 +0000
Message-ID: <204303.c1383298559@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383298559
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't have a better solution to propose now, just wanted to mention that using both a different apple_sdk version and using Qt libs does not have an obvious example (you can list them explicitly in the set after callPackage, but I'm likely not the only person who wondered "how do I do the equivalent of `qt5.callPackage` and `darwin.apple_sdk_11_0.callPackage` at the same time". (without reading the implementation and understanding the internals) `callPackageWith` would make it more explicit. There are more combinations with other namespaces too, since we've got `darwin.apple_sdk.frameworks`, but also `darwin.apple_sdk.libs`

So, a more composable / approachable way would be great.
