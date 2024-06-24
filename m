From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Storage issues on XPS 15 9560 due to kernel regression; failing cryptsetup
Date: Mon, 24 Jun 2024 16:33:08 +0000
Message-ID: <253418.c2186973673@nixpkgs.nixlore.dev>
In-Reply-To: <253418@nixpkgs.nixlore.dev>
References: <253418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253418#issuecomment-2186973673
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have what looks very like this bug on a Dell 7090 micro with two NVMe drives running unstable with kernel 6.6.34; error occurs about once a day, always on the Crucial P3 2TB drive.  I have just taken the system backlevel to kernel 6.1.94 and will monitor and report back.
