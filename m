From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monitor: "Show indicators in Wingpanel" does not work
Date: Thu, 25 Aug 2022 20:05:18 +0000
Message-ID: <188318.c1227706054@nixpkgs.nixlore.dev>
In-Reply-To: <188318@nixpkgs.nixlore.dev>
References: <188318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188318#issuecomment-1227706054
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package description says:

>To use the wingpanel indicator in this application, see the Pantheon section in the NixOS manual.

So i added this to my config. and now it works:

`services.xserver.desktopManager.pantheon.extraWingpanelIndicators = with pkgs; [ monitor ];`

![Screenshot from 2022-08-25 23-16-40](https://user-images.githubusercontent.com/91113/186772189-3abe8449-829c-4669-b607-ab2c0281f38c.png)
