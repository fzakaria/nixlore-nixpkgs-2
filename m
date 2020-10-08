From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Thu, 08 Oct 2020 21:01:35 +0000
Message-ID: <99019.c705821259@nixpkgs.nixlore.dev>
In-Reply-To: <99019@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#issuecomment-705821259
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better way of doing this I think, would simply to have an option that can but set to something like this: `"${pkgs.redshift}/bin/redshift"`
