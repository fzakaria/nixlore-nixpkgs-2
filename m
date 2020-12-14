From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Mon, 14 Dec 2020 15:12:07 +0000
Message-ID: <105796.c744505713@nixpkgs.nixlore.dev>
In-Reply-To: <105796@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#issuecomment-744505713
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a pretty bad solution, though. This means that everyone has to maintain a package set of browser extensions (versions, hashes, etc.) by themselves, duplicating each other efforts. If those extensions were available to choose from in Nixpkgs, this might make sense, but as-is this just adds maintenance effort for the users to duplicate a perfectly good package manager that's already included in Firefox anyway.

We discuss having them in a nix-community maintained repo here: https://github.com/NixOS/nixpkgs/issues/105783
