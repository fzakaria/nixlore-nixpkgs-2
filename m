From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.12-12 -> 6.9.12-14
Date: Tue, 01 Jun 2021 18:07:15 +0000
Message-ID: <125120.c852337739@nixpkgs.nixlore.dev>
In-Reply-To: <125120@nixpkgs.nixlore.dev>
References: <125120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125120#issuecomment-852337739
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle All of the CVEs left unchecked in the issue you linked just specify version bounds in the form of `< 7.x.x-x`. These are most likely false positives, that don't take upstreams backports of fixes into account. Also the [release notes](https://github.com/ImageMagick/ImageMagick6/releases/tag/6.9.12-14) don't mention any security fixes, but I'm not sure if they would though...
