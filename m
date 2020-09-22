From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Tue, 22 Sep 2020 16:31:51 +0000
Message-ID: <98471.c696835913@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-696835913
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on darwin:
1. Add `Foundation` framework to buildInputs
2. Another error:
```
error: could not find native static library `intl`, perhaps an -L flag is missing?

error: aborting due to previous error

error: could not compile `gettext-sys`.
```
