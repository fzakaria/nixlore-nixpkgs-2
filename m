From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Make challenges world readable
Date: Mon, 26 Oct 2020 09:49:57 +0000
Message-ID: <101726.r516613027@nixpkgs.nixlore.dev>
In-Reply-To: <101726@nixpkgs.nixlore.dev>
References: <101726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101726#pullrequestreview-516613027
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems good! I gave it a thorough testing locally, and I'm happy with the resulting permissions for all the services. #100356 is still relevant as those examples are (manually) generating certificates that the web servers themselves will use. If you see any other parts of that doc that need updating to reflect this change please update them, but I think it's fine.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
