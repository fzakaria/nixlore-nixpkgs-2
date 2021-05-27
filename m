From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.6.5 -> 2.7.0
Date: Thu, 27 May 2021 01:29:04 +0000
Message-ID: <124505.c849244917@nixpkgs.nixlore.dev>
In-Reply-To: <124505@nixpkgs.nixlore.dev>
References: <124505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124505#issuecomment-849244917
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.postgresql.package = pkgs.postgresql_13;` got me farther along in the import

New error:
```
[2021-05-26 18:26:41] Remapping 'https://SITENAME1.example.com' 'https://SITENAME2.example.com'
[2021-05-26 18:26:44] Restoring uploads, this may take a while...
[2021-05-26 18:26:44] EXCEPTION: No such file or directory - rsync
```

It has the rsync failure even if it isn't remapping domain names.
