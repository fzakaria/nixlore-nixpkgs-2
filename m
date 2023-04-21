From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.django-haystack
Date: Fri, 21 Apr 2023 07:51:07 +0000
Message-ID: <227395.c1517420219@nixpkgs.nixlore.dev>
In-Reply-To: <227395@nixpkgs.nixlore.dev>
References: <227395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227395#issuecomment-1517420219
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Hydra, the last successful build was in Nixpkgs version cc443761cbe4abfb6b0808c48de99622ffab0f14. I've tried to use "git bisect" to find the first failure of the build but didn't have much success because there is a stretch where many other packages are broken that are dependencies of python and these build failures might be hiding the underlying reason for the broken haystack package.
