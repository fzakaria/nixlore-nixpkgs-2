From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add pre and post start options
Date: Sat, 12 Jun 2021 01:18:39 +0000
Message-ID: <126479.c859976171@nixpkgs.nixlore.dev>
In-Reply-To: <126479@nixpkgs.nixlore.dev>
References: <126479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126479#issuecomment-859976171
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that would work because the service definition in the module already populates `preStart` and `postStart` ... ?
