From: "daiyam" <daiyam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] VSCodium Release Number
Date: Thu, 21 Oct 2021 02:34:24 +0000
Message-ID: <142361.c948200725@nixpkgs.nixlore.dev>
In-Reply-To: <142361@nixpkgs.nixlore.dev>
References: <142361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142361#issuecomment-948200725
X-GitHub-Login: daiyam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-update fails if + is used

Same issue with rpm, the spec don't allow `+`.

> There's also an RFC re. version normalisation here: NixOS/rfcs#107

So the version `1.61.2.21293` should be ok.
If the tag name is still `1.61.2+21293` would it be fine? (VSCode is using semver)

> What would be a situation in which we would need a release number? Eg has this been an issue in the past?

In July, we had the issue that VSCodium wasn't able to connect to the OpenVSX due to some changes in VSCode source code. It was found out after the release...
I'm preparing just in case.
