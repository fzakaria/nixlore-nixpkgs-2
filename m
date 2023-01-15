From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Sun, 15 Jan 2023 17:05:56 +0000
Message-ID: <209189.c1383201684@nixpkgs.nixlore.dev>
In-Reply-To: <209189@nixpkgs.nixlore.dev>
References: <209189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209189#issuecomment-1383201684
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this (for me or anyone else): build an ISO image with this PR and boot it with EFI, verify that timeout is honored, including null or 10s (the original default).
