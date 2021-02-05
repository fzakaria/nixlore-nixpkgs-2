From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx SSL stapling fails when service starts before network is online
Date: Fri, 05 Feb 2021 22:56:59 +0000
Message-ID: <112001.c774332738@nixpkgs.nixlore.dev>
In-Reply-To: <112001@nixpkgs.nixlore.dev>
References: <112001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112001#issuecomment-774332738
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a bit afraid to enable it as it slows down bootup. This will cause nginx to take up to 90 seconds to start up if for example you start it on a server without internet...

such a server cannot use stapling, so this is a bit moot
