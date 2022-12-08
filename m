From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 08 Dec 2022 16:52:44 +0000
Message-ID: <199363.c1343012196@nixpkgs.nixlore.dev>
In-Reply-To: <199363@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#issuecomment-1343012196
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran the new manual through our diff scripts. the diff is huge (120k lines :fearful:) so we didn't inspect everything, but what we did check looks a lot better now. (except for the syntax highlighting of multine strings in options.html, that seems to be confused. but was before too, so no harm done)
