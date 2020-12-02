From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflow/reviewdog: Add shellcheck GitHub Action
Date: Wed, 02 Dec 2020 12:01:28 +0000
Message-ID: <105641.c737186725@nixpkgs.nixlore.dev>
In-Reply-To: <105641@nixpkgs.nixlore.dev>
References: <105641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105641#issuecomment-737186725
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does it handle `@variables@` that need to be substituted? It won't error on those?

Seems its the same as @SuperSandro2000 referred to 

> How do we handle things like https://github.com/lukegb/nixpkgs/pull/1/files#annotation_652947792? This is clearly a false positive and we have lots of those.
