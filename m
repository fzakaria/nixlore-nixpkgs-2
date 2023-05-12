From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.trivialBuild: generate autoload file
Date: Fri, 12 May 2023 11:55:41 +0000
Message-ID: <231411.c1545626905@nixpkgs.nixlore.dev>
In-Reply-To: <231411@nixpkgs.nixlore.dev>
References: <231411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231411#issuecomment-1545626905
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @aidalgol This PR breaks your header-file-mode package. I think it's a bug in your package: it should be named as `header-file` instead of `header-file-mode` if it `(provide 'header-file)`.

What other packages does it break? If it breaks anything else maybe we can just do `... || true` to ignore the autoload generation failure?
