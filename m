From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpaperd will not start, and presents no output
Date: Thu, 05 Oct 2023 06:02:33 +0000
Message-ID: <259086.c1748131307@nixpkgs.nixlore.dev>
In-Reply-To: <259086@nixpkgs.nixlore.dev>
References: <259086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259086#issuecomment-1748131307
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing daemon is a home manager problem, so please report on its repo.
For what concerns the config file location, in version 0.2.0 the file was named output.conf, in version 0.3.0 it's called wallpaper.toml (https://github.com/danyspin97/wpaperd/commit/a76fb565cf6193e54022c17bb96160481a8a679e#diff-42cb6807ad74b3e201c5a7ca98b911c5fa08380e942be6e4ac5807f8377f87fcR41). 
wpaperd.conf and wpaperd.toml are the (old and new) other config files
It could be a wpaperd bug since I don't see any attempt to open wallpaper.conf
