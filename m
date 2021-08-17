From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua updater: support in-repo rockspecs
Date: Tue, 17 Aug 2021 22:00:04 +0000
Message-ID: <134336.rc690752668@nixpkgs.nixlore.dev>
In-Reply-To: <134336.rc690403986@nixpkgs.nixlore.dev>
References: <134336@nixpkgs.nixlore.dev> <134336.rc690403986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134336#discussion_r690752668
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -1,89 +1,89 @@
> -name,server,version,luaversion,maintainers

For info, I edit the csv with either https://github.com/saulpw/visidata, libreoffice or neovim. I am not fond of json because of the absence of comments (also I like csv brevity) but I am open to changing it to json (in a follow up PR if someone is interested to do it).  I would like the `vim-plugin-names` to support more parameters like the luarocks-packages.csv . Using a similar format for both could be interesting.
