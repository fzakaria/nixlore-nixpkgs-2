From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-tools.buildImage contents attribute is assumed to be a string
Date: Mon, 27 Jun 2022 20:09:54 +0000
Message-ID: <179371.c1167832424@nixpkgs.nixlore.dev>
In-Reply-To: <179371@nixpkgs.nixlore.dev>
References: <179371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179371#issuecomment-1167832424
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to try solve this temporarily by consolidating a buildEnv with all the contents in one package that I can use in place of a list of packages.
