From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update transitive-broken.yaml
Date: Wed, 19 Apr 2023 11:07:33 +0000
Message-ID: <226897.c1514546061@nixpkgs.nixlore.dev>
In-Reply-To: <226897@nixpkgs.nixlore.dev>
References: <226897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226897#issuecomment-1514546061
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages all depend on packages marked as broken. Removing them from the list won't make them ship. You need to fix the underlying build failure and remove the broken flag of those packages.
