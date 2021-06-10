From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: init 0.8.4
Date: Thu, 10 Jun 2021 08:47:16 +0000
Message-ID: <126409.c858437129@nixpkgs.nixlore.dev>
In-Reply-To: <126409@nixpkgs.nixlore.dev>
References: <126409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126409#issuecomment-858437129
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix should look something like
```
    ++ lib.optionals stdenv.isDarwin [ Security ]);
```
adding this to buildInputs.

You will also need to change the all-packages to pass the Security framework from darwin.

Let me know if you want more details.

Feel free to ping me to test again.
