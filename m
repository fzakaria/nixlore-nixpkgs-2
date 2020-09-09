From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: init at 0.4.4
Date: Wed, 09 Sep 2020 18:24:54 +0000
Message-ID: <92714.c689737077@nixpkgs.nixlore.dev>
In-Reply-To: <92714@nixpkgs.nixlore.dev>
References: <92714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92714#issuecomment-689737077
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure size impact is very high, so better to leave it off

```
before:
/nix/store/2gc8k37axihp6b0bxp56cs41yhb623fw-rbw-0.4.4	  69.9M
after:
/nix/store/hjkka5dlx572l3hnmyj9xkdvwyahdwda-rbw-0.4.4	 499.6M
```

binary executes, merging
