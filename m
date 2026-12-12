From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ammonite, avfs, httrack, nikto, xbase: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:40:07 +0000
Message-ID: <601270.c7658519685@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270#issuecomment-7658519685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing.  Applied the first three: nikto's attributes now sit at the top, xbase patches `xbase64-config` in `postInstall` like avfs (output unchanged), and the avfs comment names `davpass` and `ftppass`.  Added a summary to the description.
