From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Fri, 30 Sep 2022 21:07:33 +0000
Message-ID: <192671.c1264025137@nixpkgs.nixlore.dev>
In-Reply-To: <192671@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#issuecomment-1264025137
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. Feel free to take a look at the doas and sudo modules to see how they do the sudo support. Also take note of the special SSH_AUTH_SOCK or whatever handling doas does in order to match the sudo module. Maybe not necessary, but good to keep in m ind.
