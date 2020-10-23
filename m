From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark failing to build packages in 20.09 as broken
Date: Fri, 23 Oct 2020 23:13:10 +0000
Message-ID: <100111.c715627677@nixpkgs.nixlore.dev>
In-Reply-To: <100111@nixpkgs.nixlore.dev>
References: <100111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100111#issuecomment-715627677
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is so we don't ping the entire list when staging and staging-next PRs are opened.

EDIT: And there's probably an API limitation somewhere in there.
