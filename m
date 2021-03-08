From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] google-chrome-89.0.4389.72 fails to start because libxshmfence is not found
Date: Mon, 08 Mar 2021 10:34:16 +0000
Message-ID: <115387.c792659508@nixpkgs.nixlore.dev>
In-Reply-To: <115387@nixpkgs.nixlore.dev>
References: <115387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115387#issuecomment-792659508
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've pushed e0903936cb04ef00ec8a23677b131d4fe9c4895c to fix this (forgot to backport that commit).
I did update my script for backporting Chromium commits to consider the ones for Google Chrome as well so that should hopefully help avoiding such issues in the future.
