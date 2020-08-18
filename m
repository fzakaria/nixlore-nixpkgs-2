From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma broke after recent updates on unstable channel
Date: Tue, 18 Aug 2020 20:14:26 +0000
Message-ID: <95636.c675689834@nixpkgs.nixlore.dev>
In-Reply-To: <95636@nixpkgs.nixlore.dev>
References: <95636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95636#issuecomment-675689834
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The likely culprit (though I'm not super familiar with QML) is that these lines:

https://github.com/NixOS/nixpkgs/blob/feb9c28902eca0384484004e0b7dfe5ac8661d6c/pkgs/development/libraries/qt-5/5.12/qtdeclarative.patch#L8-L18

Are not present in the 5.14 version of the patch:

https://github.com/NixOS/nixpkgs/blob/feb9c28902eca0384484004e0b7dfe5ac8661d6c/pkgs/development/libraries/qt-5/5.14/qtdeclarative.patch#L1-L13
