From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix build on Darwin, fix test timeout
Date: Mon, 20 Feb 2023 17:50:47 +0000
Message-ID: <217000.c1437369941@nixpkgs.nixlore.dev>
In-Reply-To: <217000@nixpkgs.nixlore.dev>
References: <217000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217000#issuecomment-1437369941
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion , added a potential fix for the Linux integration tests.

You've mentioned darwin tests, but I don't think the current integration test for `keepassxc` has darwin support. It's using the x11. Would it be relevant under darwin?

I was unable to find any darwin-specific integration tests in `nixos/tests` for any GUI application, unfortunately.
