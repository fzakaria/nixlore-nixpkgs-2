From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `atftpd` is not serving the correct path
Date: Mon, 13 Jun 2022 09:11:42 +0000
Message-ID: <177281.c1153672014@nixpkgs.nixlore.dev>
In-Reply-To: <177281@nixpkgs.nixlore.dev>
References: <177281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177281#issuecomment-1153672014
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It's my fault.



> `root = /srv/tftp;` causes that directory to be copied into the store when the system is built, and that new store path will be used. if you quote it instead (`root = "/srv/tftp";`) you should get your expected behavior.
