From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: globalprotect-openconnect package installs wrong version
Date: Fri, 03 Dec 2021 03:54:08 +0000
Message-ID: <148378.c985193915@nixpkgs.nixlore.dev>
In-Reply-To: <148378@nixpkgs.nixlore.dev>
References: <148378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148378#issuecomment-985193915
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of e66cf1256f4cb44bac249c332461f0cb413e5964 from https://github.com/NixOS/nixpkgs/pull/143712.  It didn't actually update the git commit hash, it just changed the hash away from base32 encoding.  :(
