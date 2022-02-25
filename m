From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Fri, 25 Feb 2022 19:28:29 +0000
Message-ID: <119049.r894077312@nixpkgs.nixlore.dev>
In-Reply-To: <119049@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#pullrequestreview-894077312
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: Both elixir tuples and lists are encoded using nix lists. Could we let the program that reads the configuration figure out which one of these it expects automatically and use that? Similarly, for elixir maps and keyword lists, which are both encoded using nix maps.

Would it be possible to serialize to JSON, but then generate an elixir config which just serializes the JSON to the appropriate structure?
