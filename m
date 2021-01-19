From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 87.0.4280.141 -> 88.0.4324.96
Date: Tue, 19 Jan 2021 21:38:05 +0000
Message-ID: <110010.c763157675@nixpkgs.nixlore.dev>
In-Reply-To: <110010@nixpkgs.nixlore.dev>
References: <110010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110010#issuecomment-763157675
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chromium` builds and briefly tested working fine for me on `x86_64-linux`.

However, `nixosTests.chromium` fails with the following error:
```
AssertionError: new window did not appear within 60 seconds
```
