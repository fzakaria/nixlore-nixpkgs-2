From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password-gui doesn't support PAM
Date: Thu, 28 Mar 2024 18:31:27 +0000
Message-ID: <240810.c2025861097@nixpkgs.nixlore.dev>
In-Reply-To: <240810@nixpkgs.nixlore.dev>
References: <240810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240810#issuecomment-2025861097
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JJ-Atkinson Thanks for the quick response. I don't think the `security.pam.services` would be relevant, but I am very intrigued by you disabling the GNOME Keyring. I can't use system authentication to unlock 1Password regardless of whether I have the keyring enabled or not (though disabling it does prevent 1Password from saving a 2FA token so it doesn't prompt me for 2FA on every login).

@amaxine Thanks for the input and suggestion. I'm also reaching out to their support. Depending on how that goes I'll either open a new `nixpkgs` issue or drop a positive update here if I figure out what's wrong (unless someone suggests a better place for such wisdom to go. Maybe the wiki?).
