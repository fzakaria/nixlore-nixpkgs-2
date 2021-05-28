From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 28 May 2021 21:05:59 +0000
Message-ID: <124095.c850669540@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095#issuecomment-850669540
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just updating sqlalchemy when I noticed it was also blocking the manual in here. I rebased the commit on top of staging-next and disabled xdist, which seems to be the issue.

Upstream also uses xdist, but I bet our situation is a bit difference with regards to parallelism and congestion.

https://github.com/NixOS/nixpkgs/pull/124803
