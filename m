From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to declaratively install LibreOffice extensions
Date: Thu, 26 Oct 2023 18:42:53 +0000
Message-ID: <235416.c1781680226@nixpkgs.nixlore.dev>
In-Reply-To: <235416@nixpkgs.nixlore.dev>
References: <235416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235416#issuecomment-1781680226
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mikilio There could be a way to do it with the plugins. At least from what I found with the LanguageTool plugin, they have a github and you could do generate the sha256 hashs from the tagged releases (or even the git commits themselves). Or even possibly, use the plugins website (https://extensions.libreoffice.org), grab the download links for each extension, create the sha hash from the objects in the link. This is just a working theory of how it could be done but I'm unsure of how feasible it is.

--Edit--
Ah I just noticed that the extensions page that Libreoffice has actually changes the links ever so slightly for every update, so it would be hard to keep track of those new links. But for the extensions that have git links, they would be easiest to add into NixOS as declarative options
