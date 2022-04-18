From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Mon, 18 Apr 2022 03:25:19 +0000
Message-ID: <169115.c1101056630@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1101056630
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't a nixos/home-manager/etc managed `gitconfig` read only? So wouldn't it be problematic anyway that `gh` is writing the credentials to the file?
