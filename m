From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtual console font when hidpi is set to true gets reset to small default
Date: Mon, 16 Aug 2021 18:29:33 +0000
Message-ID: <125109.c899726893@nixpkgs.nixlore.dev>
In-Reply-To: <125109@nixpkgs.nixlore.dev>
References: <125109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125109#issuecomment-899726893
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer have this issue / this issue seems resolved.

If I now remove `boot.initrd.kernelModules = [ "amdgpu" ];`, the font size in the linux console (tty) no longer seems to reset itself to the smaller default.
