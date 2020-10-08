From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 08 Oct 2020 21:59:46 +0000
Message-ID: <95542.c705845885@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-705845885
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed complete (but not working) code for sysroot using Python. I'm having trouble debugging a cargoSha256 issue. I'll try to push a test this evening, but it might take a day or two to write.

@Ericson2314 I just realized that putting target.json info in stdenv.hostPlatform would work if I simply add more target.json defaults to embedded platforms than non-embedded platforms. Should I give that a shot?
