From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Mon, 24 May 2021 19:10:29 +0000
Message-ID: <124273.c847271202@nixpkgs.nixlore.dev>
In-Reply-To: <124273@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#issuecomment-847271202
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could have `9.needs: port to oldstable`. Or have a command if it needs to be more specific.

I would rather have explicit branch targets. Less likely to have issues with EOL windows (where there's two "supported stable releases); and less reliance on someone (probably a release manager) remembering to update what's referenced by old / new, and then communicating that to entire community.

EDIT: english... my only weakness.

EDIT EDIT: Also, explicit branch targets may allow for edge cases like backporting something to an EOL release (e.g. critical CVEs such as the recent bash vulnerability).
