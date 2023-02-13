From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nitime: disable test_psd_matlab
Date: Mon, 13 Feb 2023 22:31:22 +0000
Message-ID: <216091.c1428787844@nixpkgs.nixlore.dev>
In-Reply-To: <216091@nixpkgs.nixlore.dev>
References: <216091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216091#issuecomment-1428787844
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. They're not casting their floats to integers in the test and matplotlib must have only just started caring. I've opened https://github.com/nipy/nitime/issues/198 if only so that anyone else who runs into this knows they're not alone.
