From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.resolvelib: 0.7.1 -> 0.5.5
Date: Wed, 08 Dec 2021 22:13:59 +0000
Message-ID: <133064.c989270208@nixpkgs.nixlore.dev>
In-Reply-To: <133064@nixpkgs.nixlore.dev>
References: <133064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133064#issuecomment-989270208
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to add a package to my setup (https://github.com/trailofbits/pip-audit, a fairly popular scanner for known python vulnerabilities) which has a dependency on more recent resolvelib, so I had to create an overlay for that. I don't use Ansible.
