From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 1.48.0 -> 1.54.0; atom-beta: broken
Date: Wed, 24 Feb 2021 22:18:27 +0000
Message-ID: <114277.c785422045@nixpkgs.nixlore.dev>
In-Reply-To: <114277@nixpkgs.nixlore.dev>
References: <114277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114277#issuecomment-785422045
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

atom-beta doesn't work, apparently it fails to do so with renamed binaries. Gotta rename beta packet to being just 'atom'.

This will break things for users with both in environment, but I doubt that anyone does that (they share configs after all)
