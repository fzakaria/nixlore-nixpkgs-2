From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add option to set GUI credentials
Date: Sat, 16 Apr 2022 17:54:54 +0000
Message-ID: <121811.c1100720821@nixpkgs.nixlore.dev>
In-Reply-To: <121811@nixpkgs.nixlore.dev>
References: <121811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121811#issuecomment-1100720821
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except it doesnt appear to work as a hash when you set it this way, it seems to require plaintext.

as per

https://docs.syncthing.net/users/syncthing.html#cmdoption-gui-password 

 Specify new GUI authentication password, to update the config file. Read from the standard input stream if only a single dash (-) is given. The password is hashed before writing to the config file. As a special case, giving the existing password hash as password will leave it untouched.
