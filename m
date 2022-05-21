From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager race condition
Date: Sat, 21 May 2022 11:59:57 +0000
Message-ID: <171281.c1133607630@nixpkgs.nixlore.dev>
In-Reply-To: <171281@nixpkgs.nixlore.dev>
References: <171281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171281#issuecomment-1133607630
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having similar issues on a Dell XPS 9510, but without any intermittency (it just always fails to start). Next time, I'll see whether `systemctl restart display-manager` (as root?) is a workaround. The last good nixpkgs commit I have is 5181d5945ed (15th April), and it has been bad since I updated to d89d7af1ba2 (12th May), including 48037fd90426e44e4bf03e6479e88a11453b9b66 (21st May).
