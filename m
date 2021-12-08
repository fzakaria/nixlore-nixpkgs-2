From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove bash array compatibility hack
Date: Wed, 08 Dec 2021 13:46:36 +0000
Message-ID: <147629.c988828021@nixpkgs.nixlore.dev>
In-Reply-To: <147629@nixpkgs.nixlore.dev>
References: <147629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147629#issuecomment-988828021
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having those variables potentially undefined is not ideal to me.
I am thinking currently of defining the missing variables (preHooks, exitHooks...) and removing the complicated syntax to just `${!hooksSlice}` @andersk does that make sense to you ?
