From: "lions-tech" <lions-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dendrite: private_key must be set and private_key can not be automatically generated
Date: Wed, 12 Apr 2023 06:35:08 +0000
Message-ID: <225845.c1504739022@nixpkgs.nixlore.dev>
In-Reply-To: <225845@nixpkgs.nixlore.dev>
References: <225845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225845#issuecomment-1504739022
X-GitHub-Login: lions-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that this is not a security behavior to generate a private key when build time.

I agree, for that reason I would generate them before starting the service (see my example).
