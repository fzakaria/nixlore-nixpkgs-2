From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pre-commit` can't find modules
Date: Thu, 16 May 2024 12:33:01 +0000
Message-ID: <238345.c2115130636@nixpkgs.nixlore.dev>
In-Reply-To: <238345@nixpkgs.nixlore.dev>
References: <238345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238345#issuecomment-2115130636
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a wild guess, did you try to remove all the installed hooks and run `pre-commit install -t <hook>` again? (I need to do that every time there is an update)
