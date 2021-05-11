From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 11 May 2021 10:09:44 +0000
Message-ID: <121728.c838207099@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-838207099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should use `preStart` after all since we should be able to use `envsubst` there.
