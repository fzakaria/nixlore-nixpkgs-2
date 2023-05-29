From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.clion - hash mismatch
Date: Mon, 29 May 2023 07:12:43 +0000
Message-ID: <234716.c1566668632@nixpkgs.nixlore.dev>
In-Reply-To: <234716@nixpkgs.nixlore.dev>
References: <234716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234716#issuecomment-1566668632
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run the following command and inspect the resulting file?

```
nix-prefetch-url --type sha256 --print-path https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
```

This should give the following output on an unmodified file:
```
0ci8rx87zlrzfnik331pr7a64izpf0w4vpg1lf4pqp5cik8sg9ky
/nix/store/ngriqgqqi0a0rm0zp5497l4ws5fspyfj-CLion-2023.1.3.tar.gz
```
