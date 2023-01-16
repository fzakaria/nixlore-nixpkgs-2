From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt: set QT_PLUGIN_PATH and QML2_IMPORT_PATH when enabled
Date: Mon, 16 Jan 2023 00:34:06 +0000
Message-ID: <211003.c1383303560@nixpkgs.nixlore.dev>
In-Reply-To: <211003@nixpkgs.nixlore.dev>
References: <211003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211003#issuecomment-1383303560
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path should actually be added to `environment.profileRelativeSessionVariables`, so that plugins installed in user profiles also works. But I was reluctant to do this as it introduces much impurities to nixos. Hope someone could come up with a better idea.
