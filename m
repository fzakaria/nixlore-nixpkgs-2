From: "ivvil" <ivvil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veyon: init at 4.9.6.1
Date: Fri, 06 Oct 2023 10:26:02 +0000
Message-ID: <259236.c1750365708@nixpkgs.nixlore.dev>
In-Reply-To: <259236@nixpkgs.nixlore.dev>
References: <259236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259236#issuecomment-1750365708
X-GitHub-Login: ivvil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using veyon configurator complains about not being able to get sudo privileges, even tho polkit asks for my password. Opening with sudo from the command line works, but it throws an error when trying to import keys (`CryptoCore: failed to decrypt password!`)
