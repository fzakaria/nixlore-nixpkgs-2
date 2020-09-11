From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.pkgs.grpcio is broken in latest master
Date: Fri, 11 Sep 2020 22:26:30 +0000
Message-ID: <97811.c691338280@nixpkgs.nixlore.dev>
In-Reply-To: <97811@nixpkgs.nixlore.dev>
References: <97811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97811#issuecomment-691338280
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted 849f26d61cb4fcacb74de3c4d907688b85624f4f locally, and got it to build again - so it's definitely some incompatibility with the openssl we pass in.
