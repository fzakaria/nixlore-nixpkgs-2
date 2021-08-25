From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 11:52:07 +0000
Message-ID: <135313.c905430247@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905430247
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should have it set to what was the default when you initially deployed the machine (probably `21.05` in your case). That will lock down default values that needs manual intervention when upgrading.
