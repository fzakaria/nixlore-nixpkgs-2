From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Mon, 27 Jun 2022 08:27:17 +0000
Message-ID: <177530.c1167043423@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1167043423
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sounds like a bug in the qt setup-hook.sh ...

add qtbase + qtwayland to buildInputs and nativeBuildInputs of qutebrowser? (sorry for the chit chat)

or manually call wrapQtApp / makeQtWrapper
