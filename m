From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scrcpy: Allow using `adb` from PATH
Date: Sun, 06 Nov 2022 18:29:01 +0000
Message-ID: <197739.c1304864048@nixpkgs.nixlore.dev>
In-Reply-To: <197739@nixpkgs.nixlore.dev>
References: <197739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197739#issuecomment-1304864048
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option 4: make scrcpy *suffix* `$PATH` with `platform-tools`, so that `adb` from user `$PATH` takes precedence (if it exists), but still having a working fallback.
