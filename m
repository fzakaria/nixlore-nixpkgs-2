From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme.defaults.dnsProvider is not actually used as a default
Date: Mon, 18 May 2026 20:13:29 +0000
Message-ID: <210807.c4481672012@nixpkgs.nixlore.dev>
In-Reply-To: <210807@nixpkgs.nixlore.dev>
References: <210807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210807#issuecomment-4481672012
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it stopped working when I've switched from 25.11 to unstable recently - was no problem before. I confirm that setting `acmeRoot = null;` solves the problem. (EDIT: It's not true, turns out I was never connecting to that machine using https - that's why I thought it was working).
