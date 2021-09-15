From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousai: 0.4.2 -> 0.5.2
Date: Wed, 15 Sep 2021 14:15:19 +0000
Message-ID: <134155.r755182458@nixpkgs.nixlore.dev>
In-Reply-To: <134155@nixpkgs.nixlore.dev>
References: <134155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134155#pullrequestreview-755182458
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No longer runs on x86_64-linux:
```
Traceback (most recent call last):
  File "/nix/store/izbxf8pfi4rfs378p3v9dfv9yvwzdfi3-mousai-0.5.2/bin/..mousai-wrapped-wrapped", line 31, in <module>
    from mousai import main
  File "/nix/store/izbxf8pfi4rfs378p3v9dfv9yvwzdfi3-mousai-0.5.2/share/mousai/mousai/main.py", line 18, in <module>
    class Application(Adw.Application):
  File "/nix/store/43d7ipmasy6dl4m757n4kwcmhxyyc541-python3.9-pygobject-3.40.1/lib/python3.9/site-packages/gi/module.py", line 123, in __getattr__
    raise AttributeError("%r object has no attribute %r" % (
AttributeError: 'gi.repository.Adw' object has no attribute 'Application'
```
