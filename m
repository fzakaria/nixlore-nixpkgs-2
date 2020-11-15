From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: cannot open file with UTF-characters in filename
Date: Sun, 15 Nov 2020 15:23:46 +0000
Message-ID: <103908.c727587129@nixpkgs.nixlore.dev>
In-Reply-To: <103908@nixpkgs.nixlore.dev>
References: <103908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103908#issuecomment-727587129
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seems it works with `$ LC_ALL=C.utf-8 libreoffice`. Indeed, by default our glibc comes with only that and `C` if I am correct. 

I suppose I should simply add the locale system-wide..
