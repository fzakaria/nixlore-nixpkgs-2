From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lualatex cannot find Fira Code
Date: Fri, 09 Apr 2021 10:24:00 +0000
Message-ID: <118891.c816584581@nixpkgs.nixlore.dev>
In-Reply-To: <118891@nixpkgs.nixlore.dev>
References: <118891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118891#issuecomment-816584581
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me
```tex
\usepackage{fontspec}

\setmainfont[Path=/nix/store/41qphrp1ksc1fqm01i7khs30n1zjl56r-fira-code-5.2/share/fonts/truetype/]{FiraCode-VF.ttf}
```
