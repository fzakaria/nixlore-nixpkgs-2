From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sun, 15 Jan 2023 15:22:40 +0000
Message-ID: <204303.c1383179005@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383179005
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why should I call a specific function hidden inside the Darwin subset in order to build non-Darwin stuff?

We already do that for a lot of things that require apple sdk 11.0 but are not specific to darwin, search `darwin.apple_sdk_11_0.callPackage`

>   bar = callPackageWith [ darwin.apple_sdk.frameworks xorg ] ../foo/bar { };

How do we know what the attribute names of the packages are supposed to be, and how does it differ from the current `callPackage` exactly?
