From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexbar: init at 3.5.0
Date: Mon, 08 Jul 2024 00:14:35 +0000
Message-ID: <253525.c2212637630@nixpkgs.nixlore.dev>
In-Reply-To: <253525@nixpkgs.nixlore.dev>
References: <253525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253525#issuecomment-2212637630
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am, kind of. I managed to package seqan, but I'm having trouble creating a multiple output derivation out of it. Simply defining "dev" or "include" output doesn't copy the necessary files from the src/include folder, and doesn't result in a sequan.dev derivation.

I converted the PR to draft, and I'll try to re-create the problem. because I discarded the previous attempt
