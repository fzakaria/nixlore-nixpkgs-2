From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: Unsupported PHP version
Date: Sat, 05 Jun 2021 12:45:39 +0000
Message-ID: <125778.c855235333@nixpkgs.nixlore.dev>
In-Reply-To: <125778@nixpkgs.nixlore.dev>
References: <125778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125778#issuecomment-855235333
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`php` was just updated to `8.0` in `master`. That might be the issue. Override the `php` package with `php74` maybe?
