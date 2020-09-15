From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Tue, 15 Sep 2020 16:37:36 +0000
Message-ID: <91121.c692833646@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-692833646
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That definitely looks like a bug in Lego rather than in our script, given the accounts data was corrupt/broken. All the script/service does is create symlinks and copy files. It might be worth posting that in an issue over on go-acme/lego.
