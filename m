From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for Wordpress module is misleading
Date: Tue, 13 Apr 2021 05:50:55 +0000
Message-ID: <118359.c818457508@nixpkgs.nixlore.dev>
In-Reply-To: <118359@nixpkgs.nixlore.dev>
References: <118359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118359#issuecomment-818457508
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also would recommend you to look at https://github.com/NixOS/nixpkgs/pull/96910. The most important thing probably is to change `name` for plugins and themes to `pname` as otherwise some themes (and maybe plugins) loose settings on updating to another version as the path in the plugins or themes directory changes and they don't find them in the database any more.
