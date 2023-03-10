From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate + strip produces invalid rlib on Darwin
Date: Fri, 10 Mar 2023 09:00:16 +0000
Message-ID: <218712.c1463482762@nixpkgs.nixlore.dev>
In-Reply-To: <218712@nixpkgs.nixlore.dev>
References: <218712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218712#issuecomment-1463482762
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or even better, you can apply this patch to your nixpkgs (couldn't figure out a way to make this an override): https://github.com/bouk/nixpkgs/commit/bf5e208bf9f7c1631e08eb967263a622025226e4
