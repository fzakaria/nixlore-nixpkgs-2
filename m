From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Mon, 18 Apr 2022 03:04:20 +0000
Message-ID: <169115.c1101046495@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1101046495
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream deliberately uses absoloute paths as per https://github.com/cli/cli/commit/98f1f5ec0d570a1b89cfe249cc6fff37dc6d7ab1.

Don't think they considered that the `gh` in PATH would be a symlink.
