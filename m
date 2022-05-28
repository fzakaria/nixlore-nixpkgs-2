From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Sat, 28 May 2022 02:37:06 +0000
Message-ID: <172660.c1140147100@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1140147100
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that with compressed firmware introduced in https://github.com/NixOS/nixpkgs/pull/172820, there's now an kernel null pointer dereference on boot from the nvidia kernel module. Full dmesg at https://pb.nichi.co/museum-true-area.
