From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: slash-terminate comp-eln-load-path
Date: Sat, 26 Dec 2020 23:50:56 +0000
Message-ID: <107551.c751408083@nixpkgs.nixlore.dev>
In-Reply-To: <107551@nixpkgs.nixlore.dev>
References: <107551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107551#issuecomment-751408083
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would consider this a bug to report upstream; `comp-eln-load-path` entries should always be treated as directory paths, so the routine to generate the absolute ELN path should append a directory separator if necessary. @collares if you would like me to file a bug report, let me know.
