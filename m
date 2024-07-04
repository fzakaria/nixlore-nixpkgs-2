From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Kommit
Date: Thu, 04 Jul 2024 09:15:41 +0000
Message-ID: <217631.c2208498172@nixpkgs.nixlore.dev>
In-Reply-To: <217631@nixpkgs.nixlore.dev>
References: <217631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217631#issuecomment-2208498172
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just startet trying to package this, too.

For KDE Packages, `kdePackages.mkKDEDerivation { pname = "kommit"; }` should suffice, as far as I understand. But this fails for Kommit. The reason is that while [`pkgs/kde/generated/projects.json`](https://github.com/NixOS/nixpkgs/blob/10d723477804941e092351b774d9935ba36ed483/pkgs/kde/generated/projects.json) contains `kommit`, it is missing from [`pkgs/kde/generated/licenses.json`](https://github.com/NixOS/nixpkgs/blob/10d723477804941e092351b774d9935ba36ed483/pkgs/kde/generated/licenses.json).

But I don't know how these files are generated. @K900 you were the last to update these, can you give us more information, please?
