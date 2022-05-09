From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 21:36:56 +0000
Message-ID: <172136.c1121607337@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#issuecomment-1121607337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw that too. The failure seems to be on `compareVersions` with error `cannot compare a list with a list`. What does it mean? It works locally.

I think you are comparing two lists instead of two strings. ofborg evals everything at the same time, while you are locally most likely only evaling one thing at the time.
