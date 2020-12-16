From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups crashing
Date: Wed, 16 Dec 2020 20:31:30 +0000
Message-ID: <107011.c746966822@nixpkgs.nixlore.dev>
In-Reply-To: <107011@nixpkgs.nixlore.dev>
References: <107011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107011#issuecomment-746966822
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for help, but both ways are trying to download many gigabytes of packages... But if I put stable.cups to package list it downloads only the cups (well, I already have it in cache so it doesn't download anything), but then of-course it reports symlink conflict between unstable and stable versions of cups.

Trying the `let` thing, but how to propagate nixpkgs's config to allow unfree?
