From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 17 Oct 2023 22:33:07 +0000
Message-ID: <239722.c1767297683@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1767297683
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion:
- `lib.lists.sortUnique`: Sort the list and limits it to unique elements.
- `lib.lists.sortedAllUnique`: Whether all elements in the sorted list are unique.

That avoids @roberth's concern regarding `sort` meaning to return a sorted list in https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1651537983
