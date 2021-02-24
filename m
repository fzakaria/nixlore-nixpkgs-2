From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: set JAVA_HOME in wrapper to bundled version
Date: Wed, 24 Feb 2021 00:15:53 +0000
Message-ID: <112667.c784628228@nixpkgs.nixlore.dev>
In-Reply-To: <112667@nixpkgs.nixlore.dev>
References: <112667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112667#issuecomment-784628228
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition, the bundled JRE won't work outside of Studio's FHS environment, so it is much more of a hassle to use the bundled JDK on the command line.
