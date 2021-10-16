From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvise: 2.3.0 -> 2.4.0
Date: Sat, 16 Oct 2021 14:02:34 +0000
Message-ID: <141692.c944919940@nixpkgs.nixlore.dev>
In-Reply-To: <141692@nixpkgs.nixlore.dev>
References: <141692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141692#issuecomment-944919940
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems broken currently:
```
$ ./result/bin/cvise
Traceback (most recent call last):
  File "/nix/store/6l3bhakhysvp3b2mwx8qi5sppib5h0vj-cvise-2.4.0/bin/.cvise-wrapped", line 23, in <module>
    import chardet  # noqa: E402
ModuleNotFoundError: No module named 'chardet'
```
