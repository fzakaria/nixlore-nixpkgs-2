From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Wed, 07 Aug 2024 14:17:22 +0000
Message-ID: <244121.c2273588985@nixpkgs.nixlore.dev>
In-Reply-To: <244121@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#issuecomment-2273588985
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a build failure:

```
substituteStream() in derivation python3.11-disnake-2.9.2: ERROR: pattern ctypes.util.find_library\(\'opus\'\) doesn't match anything in file 'disnake/opus.py'
```
