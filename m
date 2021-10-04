From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing cursor theme in GNOME
Date: Mon, 04 Oct 2021 18:32:09 +0000
Message-ID: <140505.c933746473@nixpkgs.nixlore.dev>
In-Reply-To: <140505@nixpkgs.nixlore.dev>
References: <140505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140505#issuecomment-933746473
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I maintain GNOME on unstable and that is also the only channel where I support it.

I do not see the message in the journal:

```
$ journalctl -xa --since '-1 week' | grep 'cursor theme available'
$ 
```

Though I usually do not reboot my system after rebuild so I might not be running the latest Shell.

But I am not aware of any recent change that could affect this.

Did this only start recently for you?

Do you run X or Wayland session?
