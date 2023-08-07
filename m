From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unlocking of keyring from greetd
Date: Mon, 07 Aug 2023 06:46:20 +0000
Message-ID: <246197.c1667279941@nixpkgs.nixlore.dev>
In-Reply-To: <246197@nixpkgs.nixlore.dev>
References: <246197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246197#issuecomment-1667279941
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `security.pam.services.greetd.enableGnomeKeyring = true`. But yeah a template for all those login managers makes sense.
