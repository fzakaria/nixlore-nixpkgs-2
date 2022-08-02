From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrnl: 2.8.4 -> 3.0.0
Date: Tue, 02 Aug 2022 08:28:51 +0000
Message-ID: <184429.c1202180082@nixpkgs.nixlore.dev>
In-Reply-To: <184429@nixpkgs.nixlore.dev>
References: <184429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184429#issuecomment-1202180082
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, tests fail with:
> 
> ```
> Executing pytestCheckPhase
> ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
> __main__.py: error: unrecognized arguments: -n=auto
>   inifile: /build/source/pyproject.toml
>   rootdir: /build/source
> ```
> 
> Edit related to https://github.com/jrnl-org/jrnl/blob/v3.0/pyproject.toml#L133
> 
> Maybe pytest version? https://github.com/jrnl-org/jrnl/blob/v3.0/pyproject.toml#L161

Do you really need to create a override? Doesn't relaxing deps works?
