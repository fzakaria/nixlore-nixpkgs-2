From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Tue, 24 Oct 2023 00:40:25 +0000
Message-ID: <255715.c1776274553@nixpkgs.nixlore.dev>
In-Reply-To: <255715@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#issuecomment-1776274553
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the password can be set straight from the nixos module.
If not set, it will not be managed by the module but there will still be a password.
There is a no-password mode in the app, maybe if the password was left unset, it could enable that.
Anyways I think this is good enough for now.
