From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add pyserial
Date: Wed, 20 Apr 2022 17:21:37 +0000
Message-ID: <169450.c1104210526@nixpkgs.nixlore.dev>
In-Reply-To: <169450@nixpkgs.nixlore.dev>
References: <169450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169450#issuecomment-1104210526
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A full test is only possible with a plotter (I have tested that). Most one can do without a plotter is:
- draw some path
- click extentions -> export -> plot
- click apply, this will try to write data to a serial device. If no serial device is present it will fail with "Could not open serial port. Please check your device is running, connected and the settings are correct"
If pyserial is not present it would fail with a Python stacktrace that it can't find pyserial.
