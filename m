From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gast_0_2_2: init for tensorflow
Date: Thu, 04 Jun 2020 18:38:06 +0000
Message-ID: <89496.c639039249@nixpkgs.nixlore.dev>
In-Reply-To: <89496@nixpkgs.nixlore.dev>
References: <89496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89496#issuecomment-639039249
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link you provided just shows an install error. Is there a runtime error with using gast>=0.3?

Generally we try to avoid different versions in `python-modules` as this will create incoherent package sets if a user creates an envrionment with 2 different versions of the same package.
