From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] survex: 1.2.44 -> 1.4.1
Date: Thu, 24 Feb 2022 18:37:58 +0000
Message-ID: <160899.c1050147328@nixpkgs.nixlore.dev>
In-Reply-To: <160899@nixpkgs.nixlore.dev>
References: <160899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160899#issuecomment-1050147328
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tested it on my end before merging, opening samples from `http://survex.com/software/sample.tar.gz` and navigating in it.

And I verified upstream that Py3 was supported. That was part of the reason to bump this package.
The more relevant commit would be https://github.com/ojwb/survex/commit/b5a6aff283854fca3feb3a45bd5bbdfec03262fd

Remember that Py2 is EoL and unsupported now. Hence the effort to move away from it.
