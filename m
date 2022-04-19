From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add option to set GUI credentials
Date: Tue, 19 Apr 2022 13:25:42 +0000
Message-ID: <121811.c1102650669@nixpkgs.nixlore.dev>
In-Reply-To: <121811@nixpkgs.nixlore.dev>
References: <121811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121811#issuecomment-1102650669
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I missed that you could set the password via a flag, could also be a good option to implement this.
What I did in this experimental PR was to change the (a bit hacky) script directly updating the config file to also change the password field (which is fortunately hashed and not plaintext in the file).
