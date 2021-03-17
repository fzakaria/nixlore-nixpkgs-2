From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Nixops builds when documentation is enabled
Date: Wed, 17 Mar 2021 21:44:33 +0000
Message-ID: <116668.c801463229@nixpkgs.nixlore.dev>
In-Reply-To: <116668@nixpkgs.nixlore.dev>
References: <116668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116668#issuecomment-801463229
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404 I guess this happens because it looks up in NIX_PATH by default. IIRC you should be able to set e.g. `network.nixpkgs = ...`.
