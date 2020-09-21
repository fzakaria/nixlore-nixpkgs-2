From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes intermittently
Date: Mon, 21 Sep 2020 12:40:56 +0000
Message-ID: <98245.c696087720@nixpkgs.nixlore.dev>
In-Reply-To: <98245@nixpkgs.nixlore.dev>
References: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245#issuecomment-696087720
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak , I tried it, but unfortunately got the same error after a few hours:

```
Sep 22 00:33:19 serenity kernel: Code: 1f 84 00 00 00 00 00 0f 1f 00 48 8b 47 18 48 8b>
Sep 22 00:33:19 serenity kernel: slack[31795]: segfault at 18 ip 00007f96298a4460 sp 0>
```

and

```
...
[09/21/20, 23:23:24:169] info: [DND] (T029T9GUA) Will check for changes in DND status again in 5 minutes 
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
zsh: segmentation fault (core dumped)  /nix/store/7ydgdz705wrnfqv9s2rvb7k18kjcjca3-slack-4.9.1/bin/slack
/nix/store/7ydgdz705wrnfqv9s2rvb7k18kjcjca3-slack-4.9.1/bin/slack  64.24s user 9.94s system 0% cpu 14:13:16.33 total
```
