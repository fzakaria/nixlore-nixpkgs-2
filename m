From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Fri, 06 Oct 2023 20:15:25 +0000
Message-ID: <185234.c1751355842@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1751355842
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewing https://github.com/NixOS/nix.dev/pull/725 and giving this thread another read, I came to the conclusion that your proposal https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1208081317 is perfectly workable.

At some point when we get to working on a gentle introduction to the module system, we should approach the config/option distinction by starting with accessing option values through `options.<option path>.value` to make it perfectly clear, and only then show the shorthand `config.<option path>`.
