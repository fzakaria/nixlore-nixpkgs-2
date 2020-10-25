From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix linux-aarch64 build
Date: Sun, 25 Oct 2020 20:00:06 +0000
Message-ID: <101594.c716203205@nixpkgs.nixlore.dev>
In-Reply-To: <101594@nixpkgs.nixlore.dev>
References: <101594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101594#issuecomment-716203205
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one does not enable 10bit and 12bit support. It might be still worth to pursue it for aarch64, but the patch here is an easy fix to get everything related to video codes working again on aarch64.
