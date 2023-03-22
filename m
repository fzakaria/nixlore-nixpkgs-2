From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong data type for users.users.<name>.pamMount?
Date: Wed, 22 Mar 2023 22:21:39 +0000
Message-ID: <222611.c1480333885@nixpkgs.nixlore.dev>
In-Reply-To: <222611@nixpkgs.nixlore.dev>
References: <222611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222611#issuecomment-1480333885
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention of that option was just a generalized version of `cryptHomeLuks` to mount the user's home directory. You shouldn't really be specifying `user` or `mountpoint` there, they're implicit. If you want more arbitrary entries, just add them to `security.pam.mount.extraVolumes`.
