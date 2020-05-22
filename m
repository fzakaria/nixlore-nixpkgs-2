From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metasploit: 5.0.74 -> 5.0.90
Date: Fri, 22 May 2020 05:15:09 +0000
Message-ID: <88564.c632486051@nixpkgs.nixlore.dev>
In-Reply-To: <88564@nixpkgs.nixlore.dev>
References: <88564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88564#issuecomment-632486051
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `editorconfig` failure is for the generated `gemset.nix` file which needs to be resolved (by ignoring the error) for all of the `gemset.nix` files. https://github.com/NixOS/nixpkgs/pull/88431

I don't think it blocks this PR.
