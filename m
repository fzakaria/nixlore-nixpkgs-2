From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psitransfer: use buildNpmPackage
Date: Thu, 27 Jul 2023 20:11:56 +0000
Message-ID: <245426.c1654493020@nixpkgs.nixlore.dev>
In-Reply-To: <245426@nixpkgs.nixlore.dev>
References: <245426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245426#issuecomment-1654493020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyshka Please check again. The `.gitignore` was causing npm to not distribute the contents of `public/app`. See https://docs.npmjs.com/cli/v8/using-npm/developers/#keeping-files-out-of-your-package.
