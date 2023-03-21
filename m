From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2tv: 1.13.0 -> 1.14.0
Date: Tue, 21 Mar 2023 21:28:13 +0000
Message-ID: <222420.c1478606612@nixpkgs.nixlore.dev>
In-Reply-To: <222420@nixpkgs.nixlore.dev>
References: <222420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222420#issuecomment-1478606612
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `vendorHash = null;` as suggested by nix.

I guess it's because 1.14 got the vendor sub-directory here https://github.com/alexballas/go2tv/tree/v1.14.0/vendor

is there a way to confirm those are all the dependencies?
the project built fine with `sandbox = true`
