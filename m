From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord and Slack crash if a gnome notification of theirs is clicked
Date: Fri, 20 May 2022 15:49:28 +0000
Message-ID: <173783.c1133059639@nixpkgs.nixlore.dev>
In-Reply-To: <173783@nixpkgs.nixlore.dev>
References: <173783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173783#issuecomment-1133059639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you get stack trace by running `coredumpctl gdb` after the crash and entering `bt full` there?
