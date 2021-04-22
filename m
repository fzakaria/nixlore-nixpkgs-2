From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: check format of passwd entries
Date: Thu, 22 Apr 2021 14:38:31 +0000
Message-ID: <119944.c824900186@nixpkgs.nixlore.dev>
In-Reply-To: <119944@nixpkgs.nixlore.dev>
References: <119944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119944#issuecomment-824900186
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a related note, I was thinking about maybe extending the login test to also test login for an user which has been created by the nix infrastructure. Currently it only uses `useradd` which doesn't really reflect 99% of users in nixos.
