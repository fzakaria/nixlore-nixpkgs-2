From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: pass 'withX' to dbus
Date: Mon, 28 Jun 2021 18:35:10 +0000
Message-ID: <128140.c869922652@nixpkgs.nixlore.dev>
In-Reply-To: <128140@nixpkgs.nixlore.dev>
References: <128140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128140#issuecomment-869922652
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it for closure size? Could you explain the motivation in the commit message?

It's to get rid of unneeded x11 libs on my phone with nix-on-droid.

The closure size is just a tiny bit lower:

```
/nix/store/4h4l1c6228z7xs6za85l80z2dw8dy4fx-emacs-27.2   285.9M
/nix/store/zyjh12bvwi9hljk24a0i7chdhkir30bi-emacs-27.2   279.1M (without x11)
```

I updated the commit msg.
