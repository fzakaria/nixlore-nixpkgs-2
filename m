From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform_0_11: 0.11.14 -> 0.11.15
Date: Tue, 15 Jun 2021 04:50:01 +0000
Message-ID: <126909.c861166866@nixpkgs.nixlore.dev>
In-Reply-To: <126909@nixpkgs.nixlore.dev>
References: <126909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126909#issuecomment-861166866
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure of the security practice here. We use 20.09 now, so wanted to update it for others using that channel. Should I also open a PR against main? The problem there is I don't have the facilities to test the other TF versions, they all need to be bumped a minor version # due to the key leak above...
