From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Re-enable database encryption, fixes SQLCipher
Date: Thu, 25 Mar 2021 14:45:30 +0000
Message-ID: <117555.c806880004@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555#issuecomment-806880004
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to decrypt the database and provide the database decrypted to Signal, but it didn't really like it and further bugs appeared.

Just to clarify (in case you've already tested this): So with a unencrypted / normal SQLite DB (as it is currently the case) this change breaks everything again (https://github.com/signalapp/Signal-Desktop/issues/4513 or other bugs)?

Anyway, thanks for this PR! I'll have a closer look later.
