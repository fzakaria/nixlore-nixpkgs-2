From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Tue, 16 Aug 2022 14:21:18 +0000
Message-ID: <186536.c1216705685@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1216705685
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the info on what you tested. I was able to get this up myself and determine that there's one thing I forgot: Once you launch `remote-viewer`, click the menu button in the top right (three horizontal lines), select the "Preferences" option, then check "Share folder". Now you can close the Preferences dialog and mount the share in the guest. I edited my original post for the benefit of future readers.
