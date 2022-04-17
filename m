From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlang 0.2.2 is broken
Date: Sun, 17 Apr 2022 22:01:18 +0000
Message-ID: <131539.c1100955971@nixpkgs.nixlore.dev>
In-Reply-To: <131539@nixpkgs.nixlore.dev>
References: <131539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131539#issuecomment-1100955971
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately. You can test it like this:

```
$ nix-shell -p vlang --run v
Welcome to the V REPL (for help with V itself, type  exit , then run  v help ).
  NB: the REPL is highly experimental. For best V experience, use a text editor,
  save your code in a  main.v  file and execute:  v run main.v
failed    cmd: "/nix/store/57vd0nqyzh3dd2xkxpvs8hymq871cqb0-vlang-weekly.2021.51/lib/v" -skip-unused "/nix/store/57vd0nqyzh3dd2xkxpvs8hymq871cqb0-vlang-weekly.2021.51/lib/cmd/tools/vrepl.v"
failed   code: 1
builder error: folder `/nix/store/57vd0nqyzh3dd2xkxpvs8hymq871cqb0-vlang-weekly.2021.51/lib/cmd/tools` is not writable
```
