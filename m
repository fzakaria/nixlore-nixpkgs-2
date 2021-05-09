From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatty: init at 0.3.2
Date: Sun, 09 May 2021 19:30:54 +0000
Message-ID: <122373.c835870103@nixpkgs.nixlore.dev>
In-Reply-To: <122373@nixpkgs.nixlore.dev>
References: <122373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122373#issuecomment-835870103
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats a good idea. Make sure not to include `purple-matrix` the native matrix support in chatty is much better.

Also another consideration, should an override just append to the default plugin list or should it overwrite the plugin list entirely?
