From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support makeWrapperArgs
Date: Fri, 06 Oct 2023 12:14:18 +0000
Message-ID: <258384.c1750539373@nixpkgs.nixlore.dev>
In-Reply-To: <258384@nixpkgs.nixlore.dev>
References: <258384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258384#issuecomment-1750539373
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight I tested it now after your approval on the package I wanted to use this feature for, and I noticed that the quotes around `${makeWrapperArgs[@]}` in the shell script were not good. So that is the purpose of the last force push. Will merge afterwards when CI is green.
