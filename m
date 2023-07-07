From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Fri, 07 Jul 2023 11:02:44 +0000
Message-ID: <233991.r1518572710@nixpkgs.nixlore.dev>
In-Reply-To: <233991@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#pullrequestreview-1518572710
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

- Please separate the changes into two commits for package and module: `librenms: init at [...]` and `nixos/librenms: init`
- New module should be mentioned in release notes

I would prefer if someone who has actually tested this on a real setup can report back on any potential issues, before I merge this.
