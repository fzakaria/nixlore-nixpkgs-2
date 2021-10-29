From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotwell: 0.31.3 -> 0.30.14
Date: Fri, 29 Oct 2021 08:55:49 +0000
Message-ID: <141605.c954570337@nixpkgs.nixlore.dev>
In-Reply-To: <141605@nixpkgs.nixlore.dev>
References: <141605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141605#issuecomment-954570337
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking my shotwell library: I now get an error message regarding the fact that the library is using version 23 of the schema (shotwell 0.31.2) while the current version is 20 (shotwell 0.30.14). I wonder whether there’s a way to downgrade it (I mean I can just trash the db file and let shotwell re-create it as there’s nothing important in it, but it’s gonna take time and it’s not very nice)
