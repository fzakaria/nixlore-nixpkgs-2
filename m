From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Mon, 07 Mar 2022 14:43:41 +0000
Message-ID: <163128.r901765866@nixpkgs.nixlore.dev>
In-Reply-To: <163128@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#pullrequestreview-901765866
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See the few in-line comments below.

Another minor thing (for the upstream project) is to specify full paths in the `.desktop` file. For the `Exec=` line it would be perhaps something like this:
```
Exec=@CMAKE_INSTALL_PREFIX@/bin/@MAIN_PROJECT_NAME_LOWER@_gui
```
