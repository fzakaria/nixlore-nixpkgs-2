From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microdude: init at 2.3
Date: Thu, 02 Mar 2023 08:57:57 +0000
Message-ID: <219003.c1451516816@nixpkgs.nixlore.dev>
In-Reply-To: <219003@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003#issuecomment-1451516816
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After making the above changes, I now get:
```
$ nix-env -f . -iA microdude
# happy-looking build output
$ microdude
Traceback (most recent call last):
  File "/nix/store/pjcc8ibw1alwqj8640ji985wg6j0k2hr-microdude-2.3/bin/.microdude-wrapped", line 4, in <module>
    from microdude.editor import Editor
ModuleNotFoundError: No module named 'microdude'
```
I'm guessing this is now a lack of proper runtime environment setup?
