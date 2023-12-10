From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Sun, 10 Dec 2023 16:49:03 +0000
Message-ID: <250777.c1849017751@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-1849017751
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sasanidas unfortunately, not for NixOS. Since packages have to be reproducible, we cannot use external sources. But I'm assuming that we can use pre-packaged SBCL packages, which should be accessible to `sbclPackages.qlot` and make it skip the download part or something? Again, I have no hardly any exposure to CL, and just came across Guile, so I can't say much. Most of my packaging effort is just checking out the other examples, followed by trial and error.
