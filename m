From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect superuser setup instructions for paperless service
Date: Sat, 19 Aug 2023 11:07:10 +0000
Message-ID: <199568.c1684919861@nixpkgs.nixlore.dev>
In-Reply-To: <199568@nixpkgs.nixlore.dev>
References: <199568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199568#issuecomment-1684919861
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes that's right, you need to `sudo -u paperless /var/lib/paperless-manage`. I forgot I was doing that because it's so obvious. Not doing that would indeed confuse a permissions check.
