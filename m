From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-sdk-cpp: nix copy --to s3 is not working with aws-sdk-cpp 1.9.121
Date: Thu, 21 Oct 2021 06:53:59 +0000
Message-ID: <142107.c948310925@nixpkgs.nixlore.dev>
In-Reply-To: <142107@nixpkgs.nixlore.dev>
References: <142107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142107#issuecomment-948310925
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for the quick response. This was a really sneaky one.

> sorry if this broke your workflow.

Luckily nix allows rollbacks.

> I'm going to look into adding an installCheck regression test to ensure s3 stays functional on future updates.

That would be great. I’m sorry I cannot think of anything better than checking the error message of `nix copy`. When I do I let you know.
