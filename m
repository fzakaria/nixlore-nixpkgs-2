From: "jeeger" <jeeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shutter: segfaults on start
Date: Mon, 08 Nov 2021 10:05:24 +0000
Message-ID: <144448.c962993022@nixpkgs.nixlore.dev>
In-Reply-To: <144448@nixpkgs.nixlore.dev>
References: <144448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144448#issuecomment-962993022
X-GitHub-Login: jeeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error occurs under X.
```
Can't use an undefined value as an ARRAY reference at /nix/store/69z9s7zvb0maq558dsaln0ywlzd6gg0z-shutter-0.99.2/bin/.shutter-wrapped line 4932, <DATA> line 19.
	Shutter::App::fct_get_program_model() called at /nix/store/69z9s7zvb0maq558dsaln0ywlzd6gg0z-shutter-0.99.2/bin/.shutter-wrapped line 1408
	Shutter::App::STARTUP(Shutter::App=HASH(0x573d1f0)) called at /nix/store/wydyqh27m5xhawrxy839kf3v3c8byrl9-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 67
	Glib::Object::Introspection::__ANON__(Shutter::App=HASH(0x573d1f0)) called at /nix/store/69z9s7zvb0maq558dsaln0ywlzd6gg0z-shutter-0.99.2/bin/.shutter-wrapped line 10943
/tmp/nix-shell-18569-0/rc: line 1: 18649 Segmentation fault      shutter
```
