From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 09 Oct 2020 00:24:12 +0000
Message-ID: <95542.c705896316@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-705896316
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse Woo, more progress!

> @Ericson2314 I just realized that putting target.json info in stdenv.hostPlatform would work if I simply add more target.json defaults to embedded platforms than non-embedded platforms. Should I give that a shot?

Sure! That sounds good to me. But if you are stretched for time feel free to just focus on the main bits and I'll try to pitch in on that.
