From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make `rev` optional for `fetchFromGit` if `useFetchGit` is set to true
Date: Mon, 22 Nov 2021 13:24:15 +0000
Message-ID: <146991.c975518774@nixpkgs.nixlore.dev>
In-Reply-To: <146991@nixpkgs.nixlore.dev>
References: <146991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146991#issuecomment-975518774
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no proper checks implemented for `rev` being needed if `useFetchGit` is false, though.
