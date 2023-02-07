From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.apple_sdk.frameworks.System appears to be broken (aarch64-darwin)
Date: Tue, 07 Feb 2023 05:20:28 +0000
Message-ID: <163215.c1420217395@nixpkgs.nixlore.dev>
In-Reply-To: <163215@nixpkgs.nixlore.dev>
References: <163215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163215#issuecomment-1420217395
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the issue exists, `libSystem.B.tbd` actually resides in `darwin.apple_sdk_11_0.Libsystem`, and almost all occurrences of `-framework System` can be replaced by `-lSystem`. I guess that's why it hasn't been fixed so far.
