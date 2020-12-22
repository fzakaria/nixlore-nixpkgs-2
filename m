From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help packaging the `Eclipse JDT Language Server` with nix, and placing it in nixpkgs:
Date: Tue, 22 Dec 2020 19:57:49 +0000
Message-ID: <97814.c749747545@nixpkgs.nixlore.dev>
In-Reply-To: <97814@nixpkgs.nixlore.dev>
References: <97814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97814#issuecomment-749747545
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeta-00 Yes it works with older code bases. Regarding your issue, it looks like someone else has already provided some feedback. You just need to call the function with the correct attr set. In this case `callPackage` should do that.
