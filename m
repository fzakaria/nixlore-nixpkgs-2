From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Tue, 30 Aug 2022 20:50:17 +0000
Message-ID: <188863.c1232153671@nixpkgs.nixlore.dev>
In-Reply-To: <188863@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#issuecomment-1232153671
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ I would like to recommend wp4nix for the themes and plugins. I think there are three options on how to do it:

1. Just link to https://git.helsinki.tools/helsinki-systems/wp4nix which would probably lead to people downloading the large json files from your infrastructure (individually as caching these is probably hard as they change often).
2. Mirror it to GitHub to reduce the traffic on your side.
3. Create a GitHub repo with CI to create them ourselves.

Are there any options you prefer or more specifically would the first option be fine?

Kind regards
Moritz
