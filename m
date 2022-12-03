From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Sat, 03 Dec 2022 05:56:39 +0000
Message-ID: <188002.c1336086827@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1336086827
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated mime-types. Replaced:
 - `application/javascript` to `text/javascript`;
 - `application/rss+xml` to `application/x-rss+xml`;

These mime-types changes are present in the new `media-types` package - https://github.com/NixOS/nixpkgs/pull/203433



> We still need to do something about the duplicate modules. I have ran into problems with that multiple times and nginx workers than just crash.

In this PR I removed changes related to nginx modules.
