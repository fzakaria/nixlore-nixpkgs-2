From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix build blocked by deadlocked python tests
Date: Mon, 20 Feb 2023 01:37:11 +0000
Message-ID: <217247.c1436177834@nixpkgs.nixlore.dev>
In-Reply-To: <217247@nixpkgs.nixlore.dev>
References: <217247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217247#issuecomment-1436177834
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Nix could still handle such situations better, e.g. detecting deadlocks and cancel builds after a timeout.
