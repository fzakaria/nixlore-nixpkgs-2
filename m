From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Mon, 09 May 2022 23:36:46 +0000
Message-ID: <171640.c1121687801@nixpkgs.nixlore.dev>
In-Reply-To: <171640@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#issuecomment-1121687801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gimp does not like the pygtk change:

```
gimp> Error: GIMP configuration failed.
gimp>   - PyGTK 2.10.4 or newer
gimp>       *** Please install it, or skip building the python scripting extension by
gimp>       *** passing --disable-python to configure (but then you will not be able
gimp>       *** to use scripts for GIMP that are written in Python).
gimp> See the file 'INSTALL' for more help.
```
