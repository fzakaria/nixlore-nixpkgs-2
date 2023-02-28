From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo fails to open /etc/mime.types
Date: Tue, 28 Feb 2023 13:01:39 +0000
Message-ID: <218801.c1448140581@nixpkgs.nixlore.dev>
In-Reply-To: <218801@nixpkgs.nixlore.dev>
References: <218801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218801#issuecomment-1448140581
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the noise. I just found out that /etc/mime.types/ is empty, I removed it and nixos-rebuild switch didn't recreate it. So I don't know what left it there. hugo works when it isn't present
