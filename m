From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-ls: 0.7.0 -> 0.11.0, switch to buildGoModule
Date: Tue, 03 Nov 2020 13:01:31 +0000
Message-ID: <102563.c721101986@nixpkgs.nixlore.dev>
In-Reply-To: <102563@nixpkgs.nixlore.dev>
References: <102563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102563#issuecomment-721101986
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, I've reproduced it with `--check`. I suppose I just make `doCheck = false` to prevent downloads made by tests in sandbox mode.
