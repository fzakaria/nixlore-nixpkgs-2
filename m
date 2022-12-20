From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Tue, 20 Dec 2022 03:35:15 +0000
Message-ID: <204521.c1358795097@nixpkgs.nixlore.dev>
In-Reply-To: <204521@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#issuecomment-1358795097
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine here -- there's already a conflict in `node-packages.nix`, so may be best to put it here anyways.

My main uncertainty is how to structure this. For example, should you just do `photoprism x -> y + convert to buildNpmPackage`, or split into two commits (with the `buildNpmPackage` one coming before the bump to not have conflicts + an unnecessary nodePackages generation)?

Thoughts?
