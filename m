From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk* build requires lots of RAM
Date: Tue, 09 Sep 2025 12:36:34 +0000
Message-ID: <195522.c3270532320@nixpkgs.nixlore.dev>
In-Reply-To: <195522@nixpkgs.nixlore.dev>
References: <195522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195522#issuecomment-3270532320
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using zram reduces your available RAM and leads to CPU cycles spent on (de)compressing. You should be using less cores or buy more RAM.
