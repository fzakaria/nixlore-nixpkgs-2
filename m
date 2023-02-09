From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cim: init at 5.1
Date: Thu, 09 Feb 2023 00:11:32 +0000
Message-ID: <211814.c1423404637@nixpkgs.nixlore.dev>
In-Reply-To: <211814@nixpkgs.nixlore.dev>
References: <211814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211814#issuecomment-1423404637
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing on aarch64-darwin
```
Undefined symbols for architecture arm64:
  "___do_for_each_stat_pointer", referenced from:
      ___rgbc in gbc.o
  "___init", referenced from:
      ___rstart in start.o
     (maybe you meant: ___init_SIMENVIR, ___init_FILE )
  "___update_gl_to_null", referenced from:
      ___rgbc in gbc.o
  "___update_gl_to_obj", referenced from:
      ___rgbc in gbc.o
ld: symbol(s) not found for architecture arm64
```
