From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: improve unfree in summary
Date: Tue, 03 May 2022 20:58:46 +0000
Message-ID: <171444.c1116645145@nixpkgs.nixlore.dev>
In-Reply-To: <171444@nixpkgs.nixlore.dev>
References: <171444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171444#issuecomment-1116645145
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be achieved by simply patching the module that chooses the label, but I think for smaller issues like this it's worth waiting and creating configuration options upstream that allows for changing of these descriptions. I'll look into this as part of my effort in upstreaming the patches we currently have in place
