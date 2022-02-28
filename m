From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 18:01:35 +0000
Message-ID: <119049.r895356067@nixpkgs.nixlore.dev>
In-Reply-To: <119049@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#pullrequestreview-895356067
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have much time in the past couple months to make any reviews. Last Friday I finally did have some time, but I didn't want to review the code before first making sure that [a better approach pushing the complexity outside of Nix](https://github.com/NixOS/nixpkgs/pull/119049#pullrequestreview-894077312) could be viable.

Anyways, I think the code regarding the types doesn't work very well like this.

Fixing it might take some more thought though, type merging is not trivial in this case
