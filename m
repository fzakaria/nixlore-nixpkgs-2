From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor-browser: 404 error when downloading the source
Date: Wed, 28 Jul 2021 14:27:50 +0000
Message-ID: <114643.c888355141@nixpkgs.nixlore.dev>
In-Reply-To: <114643@nixpkgs.nixlore.dev>
References: <114643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114643#issuecomment-888355141
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we cache the source file, and write a code that checks the hash a the file (maybe taken from the official source) before installing, I guess the security is pretty good… At least it defeats malicious cache. Except if Tor forces distributions to alway distribute the very last version, but it would be quite extreme.
