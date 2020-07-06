From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom crashes when opening the "select file" modal
Date: Mon, 06 Jul 2020 23:22:31 +0000
Message-ID: <92487.c654511393@nixpkgs.nixlore.dev>
In-Reply-To: <92487@nixpkgs.nixlore.dev>
References: <92487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92487#issuecomment-654511393
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thank you for your help!

in  the XDG_DATA_DIRS looks like there is no gsettings-schemas:
```
[zarel@playa:~/code/nixpkgs]$ echo $XDG_DATA_DIRS | tr ':' "\n" | grep -i setting

[zarel@playa:~/code/nixpkgs]$ echo $XDG_DATA_DIRS | tr ':' "\n" | grep -i schema

[zarel@playa:~/code/nixpkgs]$ echo $XDG_DATA_DIRS | tr ':' "\n" | grep -i gtk

```

I don't understand what is the atom/electron file you're referring to, where can I find it?
