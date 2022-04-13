From: "ipvych" <ipvych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on file dialog
Date: Wed, 13 Apr 2022 13:52:34 +0000
Message-ID: <168484.c1098077911@nixpkgs.nixlore.dev>
In-Reply-To: <168484@nixpkgs.nixlore.dev>
References: <168484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168484#issuecomment-1098077911
X-GitHub-Login: ipvych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened because I used `QT_QPA_PLATFORMTHEME` and `QT_STYLE_OVERRIDE` environment variables to force Qt to use my GTK theme, removing them fixed issue with qutebrowser. 

I will try to find out why using these variables causes issues. Sorry for bothering, you can close this issue now since it is not related to qutebrowser.
