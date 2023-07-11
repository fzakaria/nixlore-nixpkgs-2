From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stale mailman lock files not cleared on reboot
Date: Tue, 11 Jul 2023 05:10:52 +0000
Message-ID: <242650.c1630131147@nixpkgs.nixlore.dev>
In-Reply-To: <242650@nixpkgs.nixlore.dev>
References: <242650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242650#issuecomment-1630131147
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the locks are only for the service itself (meaning there's no use in having the locks when the service is stopped), another option could be to remove the lock files with ExecStartPre=.
