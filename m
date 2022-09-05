From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Mon, 05 Sep 2022 15:56:23 +0000
Message-ID: <186316.c1237245050@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1237245050
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting ash lea (2022-09-05 15:04:10)
> @pacien i got this working on my fork:
> https://github.com/ashkitten/nixpkgs/commit/dbd1118fedce28ac39897445ffa819d9cdcaa422
>
> currently just downloads the aarch64 lib (my server is aarch64), so
> it'll need to be fixed up to support multiple architectures

I would prefer building from the sources instead of pulling a prebuilt
binary, but if we're going that latter route, let's not forget to add
`meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`.
