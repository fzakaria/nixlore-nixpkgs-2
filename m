From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.49.0 -> 0.51.0
Date: Sat, 29 Oct 2022 16:16:24 +0000
Message-ID: <198272.c1295888127@nixpkgs.nixlore.dev>
In-Reply-To: <198272@nixpkgs.nixlore.dev>
References: <198272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198272#issuecomment-1295888127
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, probably a fixed-output part doesn't work on darwin (by looking at ofBorg here), so if it's attempted first in there, it will fail and get propagated to other platforms, too.
