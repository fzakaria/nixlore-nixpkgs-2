From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Wed, 11 Jan 2023 14:14:02 +0000
Message-ID: <209203.c1378815764@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1378815764
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thecodrr Looking closer it turns out it's the same deal with https://github.com/thecodrr/node-html-parser in the notesnook-importer packages, but that's the only other problem. It's missing a package-lock.json in the repository and is included as a git dep on a few importer packages

(https://github.com/thecodrr/node-html-to-text is also included as a git dep from `@notesnook/core`, but it does have a package-lock.json file in the repo and so should work with our tooling as-is)

Thank you again!
