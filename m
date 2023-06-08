From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 19:24:29 +0000
Message-ID: <236675.c1583207666@nixpkgs.nixlore.dev>
In-Reply-To: <236675@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#issuecomment-1583207666
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to tell nix to put its store elsewhere to be able to run tests in the sandbox. Here is how I do it for nix-du:
https://github.com/symphorien/nix-du/blob/master/tests/common.rs#L18-L42
