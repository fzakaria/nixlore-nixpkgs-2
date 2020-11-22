From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Sun, 22 Nov 2020 20:46:35 +0000
Message-ID: <104520.c731844644@nixpkgs.nixlore.dev>
In-Reply-To: <104520@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#issuecomment-731844644
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at https://www.mankier.com/1/wsdd#Options-Client/Discovery_Mode_Options - we should enable wssd server on the samba server, and check with `wssd`'s discovery mode on the client VM that the server can be seen.
