From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.fzf-fish: 9.2 -> 9.5
Date: Mon, 03 Oct 2022 14:31:37 +0000
Message-ID: <194226.c1265535705@nixpkgs.nixlore.dev>
In-Reply-To: <194226@nixpkgs.nixlore.dev>
References: <194226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194226#issuecomment-1265535705
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on darwin (and prev 9.2):
```
$ nix build .#fishPlugins.fzf-fish
...
error: builder for '/nix/store/pc8m42rgz4iwhq62wk0fprhwfvr82m5d-fishplugin-fzf.fish-9.3.drv' failed with exit code 15;
       last 10 log lines:
       > configuring
       > building
       > running tests
       > gpg-connect-agent: failed to create temporary file '/private/tmp/nix-build-fishplugin-fzf.fish-9.3.drv-0/tmp.5EQyTwP5Hp/.gnupg/.<....>': No such file or directory
       > gpg-connect-agent: can't connect to the gpg-agent: No such file or directory
       > gpg-connect-agent: error sending standard options: No agent running
       > Script started, output file is /dev/null
       > script: fish: No such file or directory
       >
       > Script done, output file is /dev/null
       For full logs, run 'nix log /nix/store/pc8m42rgz4iwhq62wk0fprhwfvr82m5d-fishplugin-fzf.fish-9.3.drv'.
```
