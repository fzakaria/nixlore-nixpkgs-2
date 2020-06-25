From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Thu, 25 Jun 2020 21:51:57 +0000
Message-ID: <91518.c649836009@nixpkgs.nixlore.dev>
In-Reply-To: <91518@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#issuecomment-649836009
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created diffs for all derivations, from `a` their original form to `b` their mkFont version: https://gist.github.com/Valodim/d17a6bf89d6a52e56d493d3532c6fa30

For each derivation I output the file contents (just `find`) of the new package, and then a diff (`git diff --no-index a/ b/`) to the old one. It's fairly easy to spot differences in this format, but I'm sure I missed some issues :) Still, it's easy to see that the overall consistency is much better than before.
