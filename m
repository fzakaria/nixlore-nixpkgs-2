From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Sat, 09 Jan 2021 14:32:56 +0000
Message-ID: <108018.c757249106@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-757249106
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it would help if there was a `settings` option as in https://github.com/NixOS/rfcs/pull/42 and the existing interface only set settings through the settings options? This way you could use `mkForce` on the relevant sections.
