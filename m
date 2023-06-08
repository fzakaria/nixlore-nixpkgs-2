From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt config script: "cp: not replacing" fatal error
Date: Thu, 08 Jun 2023 05:25:41 +0000
Message-ID: <236501.c1581911568@nixpkgs.nixlore.dev>
In-Reply-To: <236501@nixpkgs.nixlore.dev>
References: <236501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236501#issuecomment-1581911568
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be [intentional upstream coreutils change](https://github.com/coreutils/coreutils/blob/c2173c0a52925245d4fe27890f9ced1b5d860372/NEWS#L179-L182). Seems the answer is to [use `--update=none` now](https://github.com/coreutils/coreutils/blob/c2173c0a52925245d4fe27890f9ced1b5d860372/NEWS#L89-L91).
