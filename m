From: "Ovsyanka" <Ovsyanka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monotone-1.1-unstable-2021-05-01 genkey fatal error
Date: Tue, 17 Aug 2021 21:08:17 +0000
Message-ID: <134469.c900631379@nixpkgs.nixlore.dev>
In-Reply-To: <134469@nixpkgs.nixlore.dev>
References: <134469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134469#issuecomment-900631379
X-GitHub-Login: Ovsyanka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't understand if the package is updated already.
I looked at your changelog and don't see the version change. Is it like it should be? How can I know that package is updated?

I ran these commands and the error still there.
```console
$ nix-channel --update unstable                                                                                                                                                3 ↵ 
unpacking channels...
created 3 symlinks in user environment

$ nix run unstable.monotone -c mtn genkey mail@example.com                                                                                                                         
enter passphrase for key ID [mail@example.com] (...): 
confirm passphrase for key ID [mail@example.com] (...): 
mtn: generating key-pair 'mail@example.com'
mtn: fatal: Botan::Encoding_Error: Encoding error: PBE-PKCS5 v2.0: Invalid cipher spec SHA-160
...
```

I tried to install it with nix-env and there is the same situation and version still is `monotone-1.1-unstable-2021-05-01`
