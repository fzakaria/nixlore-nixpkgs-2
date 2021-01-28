From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd: add verbose option
Date: Thu, 28 Jan 2021 23:25:42 +0000
Message-ID: <108294.c769465452@nixpkgs.nixlore.dev>
In-Reply-To: <108294@nixpkgs.nixlore.dev>
References: <108294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108294#issuecomment-769465452
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just redirect output to /dev/kmsg ?
Like loglevels already exist, so why there should be a separate flag for this?
