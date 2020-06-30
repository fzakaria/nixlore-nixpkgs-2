From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear: 2019.1.1 -> 2020.1.3, simgear: 2020.1.{1 -> 3}
Date: Tue, 30 Jun 2020 03:49:49 +0000
Message-ID: <91793.c651512269@nixpkgs.nixlore.dev>
In-Reply-To: <91793@nixpkgs.nixlore.dev>
References: <91793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91793#issuecomment-651512269
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flightgear would not build for me with this:
```
CMake Error at CMakeModules/Translations.cmake:38 (translation_dir_list):
  translation_dir_list Function invoked with incorrect arguments for function
  named: translation_dir_list
```

Let's ask ofborg to reproduce (might not work because of empty `meta.hydraPlatforms`):
@GrahamcOfBorg build flightgear
