From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: omit adding `-D_FORTIFY_SOURCE` if it would cause redefinition
Date: Sun, 30 Jul 2023 10:48:52 +0000
Message-ID: <246067.c1657106316@nixpkgs.nixlore.dev>
In-Reply-To: <246067@nixpkgs.nixlore.dev>
References: <246067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246067#issuecomment-1657106316
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of my concerns is how _few_ things cc-wrapper currently adds to the end of the command line. The general pattern is to let the command-line "win".

(urgh let's bring this back to #224822)
