From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usbmuxd on unstable has libinput errors
Date: Sun, 24 Jan 2021 17:51:19 +0000
Message-ID: <110260.c766402255@nixpkgs.nixlore.dev>
In-Reply-To: <110260@nixpkgs.nixlore.dev>
References: <110260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110260#issuecomment-766402255
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, usbmuxd reports version 1.1.1 but the issue is not with it but with libusb. According to the first log libusb reports version 1.0.24, which according to the issue I referenced above seems to be affected.
