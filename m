From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Wed, 02 Jun 2021 11:26:12 +0000
Message-ID: <125363.c852947153@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-852947153
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that adding `gjs` to `evironment.systemPackages` does not serve as a workaround, because then it fails due to not finding typelibs.  so I'm not sure just patching in the path to `gjs` will solve this.
