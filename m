From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: gitlab: 13.10.2 -> 13.11.2
Date: Wed, 28 Apr 2021 09:15:56 +0000
Message-ID: <120947.c828295666@nixpkgs.nixlore.dev>
In-Reply-To: <120947@nixpkgs.nixlore.dev>
References: <120947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120947#issuecomment-828295666
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the gitaly package wasn't updated, so it's probably still using the old one which doesn't have the `ListLFSPointers` method.
