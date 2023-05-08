From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flit: disable tests for PEP 668
Date: Mon, 08 May 2023 16:43:17 +0000
Message-ID: <230706.c1538708171@nixpkgs.nixlore.dev>
In-Reply-To: <230706@nixpkgs.nixlore.dev>
References: <230706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230706#issuecomment-1538708171
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

Yes, I tested that runing `python3 -m venv path/to/venv` to create the virtualenv, and then invoking `path/to/venv/bin/pip install requests` still works. That's also part of the use-cases that PEP 668 is considering. For example you can see it being mentioned in the error message as a workaround: <https://peps.python.org/pep-0668/#marking-an-interpreter-as-using-an-external-package-manager>
