From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snowsql fails with missing libcrypto library
Date: Sat, 11 Mar 2023 15:41:28 +0000
Message-ID: <199622.c1464938606@nixpkgs.nixlore.dev>
In-Reply-To: <199622@nixpkgs.nixlore.dev>
References: <199622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199622#issuecomment-1464938606
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this bug isn't fixed yet. I still get the same error:
```
~❯ export NIXPKGS_ALLOW_UNFREE=1                                                                                                                                                 ~took 13s ❯
~❯ nix run nixpkgs#snowsql --impure -- --accountname unknown --username alice <<<"select current_user()"                                                                                  ~❯
Password:
The library libcrypto could not be found
If the error message is unclear, enable logging using -o log_level=DEBUG and see the log to find out the cause. Contact support for further help.
Goodbye!
```
