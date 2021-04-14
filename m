From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2019-02-09
Date: Wed, 14 Apr 2021 21:57:17 +0000
Message-ID: <119469.c819874421@nixpkgs.nixlore.dev>
In-Reply-To: <119469@nixpkgs.nixlore.dev>
References: <119469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119469#issuecomment-819874421
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP - the build fails with:

```
ERROR: Could not find a version that satisfies the requirement dbus-python (from pulseaudio-dlna)
ERROR: No matching distribution found for dbus-python
```

even when `dbus-python` is mentioned in `propagatedBuildInputs`.
