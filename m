From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: Setting B2 credentials in `targetUrl` property without logging them to systemd
Date: Sat, 26 Jun 2021 14:50:11 +0000
Message-ID: <127844.c869013742@nixpkgs.nixlore.dev>
In-Reply-To: <127844@nixpkgs.nixlore.dev>
References: <127844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127844#issuecomment-869013742
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that if you do not specify a password on the command line, the password is loaded from the `FTP_PASSWORD` environment variable (even for non ftp backends). The other environment variables are public, right?
