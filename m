From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen fails to build on unstable
Date: Sat, 09 Jan 2021 05:17:12 +0000
Message-ID: <108479.c757098806@nixpkgs.nixlore.dev>
In-Reply-To: <108479@nixpkgs.nixlore.dev>
References: <108479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108479#issuecomment-757098806
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update, libguestfs doesn't need xen as a dependency, I'm trying to compile it without xen to allow vagrant and friends to build it again.

EDIT: Reference https://libguestfs.org/guestfs-building.1.html
