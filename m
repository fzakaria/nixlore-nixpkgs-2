From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage cannot start Jupyter notebook
Date: Sat, 16 Dec 2023 10:31:42 +0000
Message-ID: <258458.c1858784601@nixpkgs.nixlore.dev>
In-Reply-To: <258458@nixpkgs.nixlore.dev>
References: <258458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258458#issuecomment-1858784601
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeuner Truly sorry for the delay here! Sage 10.3.beta0 has the `notebook` upgrade patch, so it will be easy to import the upgrade patch once we have Sage 10.2 in Nixpkgs. My plan is to do that in the next couple of weeks, but hopefully in the meantime `sage -n nbclassic` is a viable alternative.
