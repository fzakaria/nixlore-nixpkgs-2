From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-oauth: init at 0.4.1
Date: Sun, 16 Oct 2022 19:32:07 +0000
Message-ID: <196309.c1280038160@nixpkgs.nixlore.dev>
In-Reply-To: <196309@nixpkgs.nixlore.dev>
References: <196309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196309#issuecomment-1280038160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this package is actually used in withings-api. It has been unmaintained since 2012 and is stuck in the python2 world.

```
❯ python hook.py
  File "/tmp/requests-oauth/oauth_hook/hook.py", line 93
    except TypeError, e:
           ^^^^^^^^^^^^
SyntaxError: multiple exception types must be parenthesized
```

or

```
❯ python tests.py
  File "/tmp/requests-oauth/tests/tests.py", line 111
    print "Go to https://api.twitter.com/oauth/authenticate?oauth_token=%s and sign in into the application, then enter your PIN" % oauth_token[0]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
SyntaxError: Missing parentheses in call to 'print'. Did you mean print(...)?
```
