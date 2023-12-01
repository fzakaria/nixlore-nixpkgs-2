From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK Inspector
Date: Fri, 01 Dec 2023 10:35:50 +0000
Message-ID: <189971.c1835857120@nixpkgs.nixlore.dev>
In-Reply-To: <189971@nixpkgs.nixlore.dev>
References: <189971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189971#issuecomment-1835857120
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I am wrong: I think this is not a standalone application but available by pressing `Ctrl+Shift+I` in any application that is built with GTK+ >= 3.14, as long as you have set `gsettings set org.gtk.Settings.Debug enable-inspector-keybinding true`. That is what the homepage you linked is saying, and it works on my system.
