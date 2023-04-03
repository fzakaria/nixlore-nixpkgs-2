From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: segmentation fault (core dumped)
Date: Mon, 03 Apr 2023 15:42:30 +0000
Message-ID: <221346.c1494557996@nixpkgs.nixlore.dev>
In-Reply-To: <221346@nixpkgs.nixlore.dev>
References: <221346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221346#issuecomment-1494557996
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be two issues with the same symptoms. The original post in this thread log seems to crash in the audio part, so I'd say it's the same bug as I face, due to Alsa Audio with Vbox > 7.
The other bug is due to ibt / nvidia driver < 530.
