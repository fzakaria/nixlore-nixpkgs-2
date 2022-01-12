From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android MTP issue in KDE: org.kde.kmtpd5: No such file or directory
Date: Wed, 12 Jan 2022 23:44:39 +0000
Message-ID: <151397.c1011553550@nixpkgs.nixlore.dev>
In-Reply-To: <151397@nixpkgs.nixlore.dev>
References: <151397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151397#issuecomment-1011553550
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the noise: it seems OnePlus 7T (my phone) udev entries are not present in `libmtp` nor `android-udev-rules`; after adding vendor/productID explicitly with some permissions, `android-file-transfer` runs fine; despite that, even adding `ENV{ID_MTP_DEVICE}="1"` to my custom rule, I got the removable device popup to show up in plasma, but trying to access the device gives me the error `The file or folder udi=/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-6 does not exist.` in dolphin
