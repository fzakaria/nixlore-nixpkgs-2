From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fscrypt is no longer experimental
Date: Sun, 19 Mar 2023 22:19:43 +0000
Message-ID: <221731.c1475416124@nixpkgs.nixlore.dev>
In-Reply-To: <221731@nixpkgs.nixlore.dev>
References: <221731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221731#issuecomment-1475416124
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, +1, sounds good to me (it actually feels quite overdue). IIRC I added it as a precaution when it was still new so that no one would loose their data due to wrong expectations but I'm not sure if the `-experimental` suffix was ever a good idea tbh. Anyway, I've never heard of any major issues and users of encryption software should be aware that it's a good idea to have backups of at least the keys/headers/metadata when storing important data.

Will you send a PR or should I take care of it?

PS: If you're interested in maintaining fscrypt (and fscryptctl) that'd be welcome as well since I don't really use it much anymore.
