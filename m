From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK apps in GNOME Shell under Wayland use primary keyboard layout for shortcuts instead of the active one
Date: Tue, 19 Jan 2021 14:45:17 +0000
Message-ID: <109826.c762886717@nixpkgs.nixlore.dev>
In-Reply-To: <109826@nixpkgs.nixlore.dev>
References: <109826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109826#issuecomment-762886717
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue for `vscode` haunts me daily sob

@aanderse you can fix this easily! Add this to your vscode settings:


     "keyboard.dispatch": "keyCode"
