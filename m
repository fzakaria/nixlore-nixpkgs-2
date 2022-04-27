From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run disabled by default on NixOS 22.05
Date: Wed, 27 Apr 2022 13:52:55 +0000
Message-ID: <170465.c1111031514@nixpkgs.nixlore.dev>
In-Reply-To: <170465@nixpkgs.nixlore.dev>
References: <170465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170465#issuecomment-1111031514
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a very clear mention in the changelog would be enough.
Enabling experimental features by default would defeat the purpose of the experimental features as people would be using them without knowing they are subject to change.

We could also add a warning about this upcoming change to the 21.11 branch when 22.05 is in beta. I think it's okay to see this warning for the ~2 weeks.

**Edit:** I see shipping nix > 2.3 as a given at this point
**Edit 2:** I 'd also like to highlight my dissatisfaction here (again) that a previously stable feature became experimental again. It leads to unnecessary work as this issue demonstrates.
