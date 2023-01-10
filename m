From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Tue, 10 Jan 2023 08:48:09 +0000
Message-ID: <203011.c1376917751@nixpkgs.nixlore.dev>
In-Reply-To: <203011@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#issuecomment-1376917751
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually started working on something like this some months ago, but haven't had anything public. It's nice to see this work!
There is two things, that could maybe be added at some point...

Automatically checking if the firewall rules have any errors during building https://gist.github.com/eyJhb/df58ee022def792c9609235631ede060#file-firewal-nftables-nix-L6-L41

And the ability to add files to be included in the main nftables configuration, instead of lines -> https://gist.github.com/eyJhb/df58ee022def792c9609235631ede060#file-firewal-nftables-nix-L189-L198 and https://gist.github.com/eyJhb/df58ee022def792c9609235631ede060#file-firewal-nftables-nix-L116

Maybe a separate issue would be ideal, where such things could be discussed? :)
