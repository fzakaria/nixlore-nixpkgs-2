From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.7.9 -> 2.0.9
Date: Mon, 12 Dec 2022 10:56:14 +0000
Message-ID: <202175.c1346269122@nixpkgs.nixlore.dev>
In-Reply-To: <202175@nixpkgs.nixlore.dev>
References: <202175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202175#issuecomment-1346269122
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we probably still want to rename the executables, otherwise the desktop item won't work :thinking: 

```
$ ls /nix/store/siv5lgi8smsrwi9n05avknpfpcq7yzlq-rambox-2.0.9/bin/
rambox-2.0.9

$ cat /nix/store/siv5lgi8smsrwi9n05avknpfpcq7yzlq-rambox-2.0.9/share/applications/rambox.desktop | grep Exec
Exec=rambox
```
