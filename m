From: "bmilanov" <bmilanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: add udev rules
Date: Sat, 20 Feb 2021 10:57:04 +0000
Message-ID: <113682.c782606149@nixpkgs.nixlore.dev>
In-Reply-To: <113682@nixpkgs.nixlore.dev>
References: <113682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113682#issuecomment-782606149
X-GitHub-Login: bmilanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Ales!

Thank you for the contribution!

Adding to Sandro's suggestions, instead of:

`
    install -D $rules_file "$out/lib/udev/rules.d/$rules_file"
`

let's have:

`
    install -D 99-uuu.rules "$out/lib/udev/rules.d/$rules_file"
`

What do you think?
