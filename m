From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: users.user."user".openssh.authorizedKeys.keys doesnt have expected behaviour
Date: Sun, 25 Sep 2022 07:16:57 +0000
Message-ID: <192598.c1257137067@nixpkgs.nixlore.dev>
In-Reply-To: <192598@nixpkgs.nixlore.dev>
References: <192598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192598#issuecomment-1257137067
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you look at sshd.service logs to see if there is an error when you try to login with a key?

This option works for everyone AFAIK.
