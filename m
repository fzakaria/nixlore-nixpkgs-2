From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Wed, 02 Nov 2022 17:54:29 +0000
Message-ID: <199077.c1301015856@nixpkgs.nixlore.dev>
In-Reply-To: <199077@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#issuecomment-1301015856
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about the currently used configurations which do not specify the folder explicitly and rely on the default: the folders will point to the new location and will start syncing a copy of the data there. This would be a very annoying breaking change for many systems. Am I missing something?
