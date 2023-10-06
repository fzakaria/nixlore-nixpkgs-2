From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support makeWrapperArgs
Date: Fri, 06 Oct 2023 12:23:04 +0000
Message-ID: <258384.c1750558542@nixpkgs.nixlore.dev>
In-Reply-To: <258384@nixpkgs.nixlore.dev>
References: <258384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258384#issuecomment-1750558542
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lilyinstarlight I tested it now after your approval on the package I wanted to use this feature for, and I noticed that the quotes around `${makeWrapperArgs[@]}` in the shell script were not good. So that is the purpose of the last force push. Will merge afterwards when CI is green.

Oh then you probably need to magic the code to support both when it's a IFS-separated string and when it's a proper bash array. Maybe check how the other npm arg arrays work or check how the python wrapper handles that (i'm on mobile and don't have a moment to look at the code myself)
