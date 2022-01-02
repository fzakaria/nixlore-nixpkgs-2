From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: misc updates
Date: Sun, 02 Jan 2022 13:31:57 +0000
Message-ID: <153206.c1003716856@nixpkgs.nixlore.dev>
In-Reply-To: <153206@nixpkgs.nixlore.dev>
References: <153206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153206#issuecomment-1003716856
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I don't know if you've seen https://github.com/numtide/nixpkgs-terraform-providers . It takes a bit of a different stance as it uses binary releases. The repo is about auto-updating the providers as I find often the case that I want to bump the terraform providers independently from the nixpkgs pin. The main downside (for now) is that the $out filesystem structure is not compatible with the ones from nixpkgs so you can't mix-and-match. With terraform 1.0 and only registry providers, it will become possible to converge both.
