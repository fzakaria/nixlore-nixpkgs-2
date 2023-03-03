From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Fri, 03 Mar 2023 20:08:50 +0000
Message-ID: <219352.c1454070467@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1454070467
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a possible "hack" is to pipe the executed command to `logger`.
