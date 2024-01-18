From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaLaTeX luaotfload fails to find a font
Date: Thu, 18 Jan 2024 16:04:58 +0000
Message-ID: <180639.c1898771970@nixpkgs.nixlore.dev>
In-Reply-To: <180639@nixpkgs.nixlore.dev>
References: <180639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180639#issuecomment-1898771970
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still having this problem: My workaround is to—whenever I run into this issue (in my case I notice this when the PDF output is once more full of many weird arcane symbols)—simply run

```
rm -rf ~/.texlive2022/texmf-var/luatex-cache/
```

and then it works again for a few days/weeks (presumably until I upgrade my LaTeX distribution or something like that; not 100% sure what the trigger is).

(Courtesy of [this stackoverflow post](https://tex.stackexchange.com/a/65087/191862).)
