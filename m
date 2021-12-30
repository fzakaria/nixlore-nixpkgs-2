From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable hangs at startup in gnome due to gnome-keyring
Date: Thu, 30 Dec 2021 06:41:26 +0000
Message-ID: <152645.c1002894025@nixpkgs.nixlore.dev>
In-Reply-To: <152645@nixpkgs.nixlore.dev>
References: <152645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152645#issuecomment-1002894025
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround (although it disables gnome keyring saved passwords)
```
      (google-chrome.override {
        commandLineArgs = [
          "--password-store=basic"
        ];
      })
```
