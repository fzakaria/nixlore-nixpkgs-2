From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: Add auto-update support
Date: Thu, 04 Mar 2021 19:58:37 +0000
Message-ID: <112179.c790891577@nixpkgs.nixlore.dev>
In-Reply-To: <112179@nixpkgs.nixlore.dev>
References: <112179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112179#issuecomment-790891577
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@otavio its default behavior is to check repology.com and check to see if there's a version difference, and attempt to build by substituting the new version. https://repology.org/project/anydesk/versions

So currently it has to wait for another repo to update it, then we will follow suit.

cc @ryantm if I'm wrong

I think having a script which is more closely reflects the "source of truth" is beneficial though
