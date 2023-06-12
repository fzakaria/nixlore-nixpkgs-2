From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 12 Jun 2023 23:32:32 +0000
Message-ID: <225401.c1588247076@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1588247076
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, Symfony Flex downloads recipes and does things on the user codebase, but the user **must** commit those changes in the repo in the end.

So my guess is that this builder **will work** with Symfony Flex if the upstream developers made a good job by including all the changes induced by it in git.

But please, feel free to give it a try and report the errors where you prefer, I don't mind.
