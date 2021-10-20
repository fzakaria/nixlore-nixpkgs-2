From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: add passthru.updateScript
Date: Wed, 20 Oct 2021 14:06:49 +0000
Message-ID: <142266.c947702707@nixpkgs.nixlore.dev>
In-Reply-To: <142266@nixpkgs.nixlore.dev>
References: <142266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142266#issuecomment-947702707
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is nix-update not working here?

Did `nix-update` ever worked with `fetchurl`? AFAIK it only works for GitHub and GitLab. Also, in this case it wouldn't work anyway because the release pages and where we search for updates are completely different (we download the updates from `clojure` official page, but get the latest release from GitHub tags).]
