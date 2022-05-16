From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install redpanda
Date: Mon, 16 May 2022 07:13:24 +0000
Message-ID: <172784.c1127309953@nixpkgs.nixlore.dev>
In-Reply-To: <172784@nixpkgs.nixlore.dev>
References: <172784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172784#issuecomment-1127309953
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the first failure, I don't think you can use it like that.
you have to check that your channel is up to date (`nix-channel --update`) and just try
`nix-shell -pA redpanda`

the second error you are getting is really odd. I should have time to test on a linux machine soon. Let me try and update you on that.
