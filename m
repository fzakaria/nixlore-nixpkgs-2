From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs wrapper loads autoloads redundantly
Date: Wed, 18 Jun 2025 12:59:51 +0000
Message-ID: <181175.c2984115397@nixpkgs.nixlore.dev>
In-Reply-To: <181175@nixpkgs.nixlore.dev>
References: <181175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181175#issuecomment-2984115397
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bestlem Sorry to revive an old issue, but I have found that `(package-activate-all)` in `early-init.el` solves the issue.
