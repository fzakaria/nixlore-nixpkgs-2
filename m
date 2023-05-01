From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: update, switch to qt6, clean up, etc
Date: Mon, 01 May 2023 12:19:49 +0000
Message-ID: <228872.c1529651332@nixpkgs.nixlore.dev>
In-Reply-To: <228872@nixpkgs.nixlore.dev>
References: <228872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228872#issuecomment-1529651332
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should pick up qtwayland ambiently if you're running it in a Wayland session, though it might be worth adding to the wrapper as well.
