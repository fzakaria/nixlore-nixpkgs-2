From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Sun, 10 Jan 2021 15:02:58 +0000
Message-ID: <94234.c757490837@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#issuecomment-757490837
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And there is a version bump for spnavcfg too:

```
  src = fetchFromGitHub {
    owner = "FreeSpacenav";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-QCHAMua4Wtn+v2fw5VdA29yg+IXHjZzT0f2VoGObFaA=";
  };
```
