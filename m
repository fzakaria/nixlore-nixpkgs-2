From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Mon, 15 Feb 2021 20:56:19 +0000
Message-ID: <107539.c779444030@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-779444030
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth remembering that everything in flakes is locked, so there is a very clear and expressive way to show which configurations are "tested and known to work", so e.g. Python updates wouldn't make it into a pythonpackages flake until updated. Hence with that and what @tadfisher pointed out, I don't think that's a real issue
