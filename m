From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Fri, 09 May 2025 10:14:42 +0000
Message-ID: <115044.c2865987840@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-2865987840
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was this closed as "not-planned" isn't this a bug?

Enabling `security.pam.services.sshd.googleAuthenticator.enable` should enable OPT authentification even with `PasswordAuthentication = false;`.
