From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update-python-libraries: always check PyPI
Date: Tue, 06 Jun 2023 23:10:07 +0000
Message-ID: <230747.c1579579158@nixpkgs.nixlore.dev>
In-Reply-To: <230747@nixpkgs.nixlore.dev>
References: <230747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230747#issuecomment-1579579158
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have mentioned an alternative: instead of adding a new `meta` attribute, I could just change the affected packages' `pname`s to equal their PyPI names. This would be simpler, but I don't know if changing a package's `pname` is something to be done lightly.
