From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 13:19:28 +0000
Message-ID: <108625.c756111509@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#issuecomment-756111509
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Didn't know we had a RFC for this (it is not merged and I didn't find it in https://github.com/NixOS/rfcs/, had to look on the open PRs). TIL.

I was trying to keep this module was similar as the current module breaking as little as possible, but I think this RFC points is fair. Following it would mean probably a completely different module as the current one, and I think this is kinda what #50979 is.

Well, will follow the #50979 PR for now and if the author doesn't answer in one or two weeks, I can probably try to open another PR following more closely RFC 42.
