From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Tue, 08 Feb 2022 02:13:04 +0000
Message-ID: <158534.c1032140249@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1032140249
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that I originally wrote this derivation to build using `xcbuild`. It worked, but it only built on aarch64-darwin. I tried to keep it (more or less) compatible with `xcbuild` even though it’s currently impure, so once x86_64-darwin gets a newer SDK, I can switch it over to building as a pure derivation.
