From: "luis-caldas" <luis-caldas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Papirus-icon-theme LibreOffice Calc wrong icon
Date: Thu, 06 Jul 2023 10:11:09 +0000
Message-ID: <231862.c1623404659@nixpkgs.nixlore.dev>
In-Reply-To: <231862@nixpkgs.nixlore.dev>
References: <231862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231862#issuecomment-1623404659
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c you're right there, the upstream does indeed use `calc` for its icon, but the compiled `.rpm` & `.dev` all use `libreoffice{version}-calc`, which could be the ones that the icon themes are basing themselves on

I also had a look at a couple of themes

||libreoffice-calc|calc|
|-|-|-|
|papirus|✓||
|flat-remix|✓||
|luv|✓||
|la-capitaine|✓||
|numix|✓||

None of them related to the program as `calc` only as `libreoffice-calc` or `libreoffice{version}-calc`
