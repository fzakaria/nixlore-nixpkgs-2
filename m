From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Sun, 27 Nov 2022 23:43:12 +0000
Message-ID: <200157.c1328371082@nixpkgs.nixlore.dev>
In-Reply-To: <200157@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#issuecomment-1328371082
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so this just looks like a bash behaviour, see [upstream docs](https://www.gnu.org/software/bash/manual/html_node/Special-Parameters.html#index-0), you cannot lie about argv0; as such, I will patch the script to hardcode the binary name

EDIT: this is a documented bug in makeWrapper: #150841
