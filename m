From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Mon, 05 Apr 2021 13:26:36 +0000
Message-ID: <118444.c813391991@nixpkgs.nixlore.dev>
In-Reply-To: <118444@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#issuecomment-813391991
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building an image with this and booting it (for the pine64 pinephone). That all went fine.

I did hit an issue with registering the binfmt wrapper, but presumably that's an issue with the tool itself (second time around it didn't want to register for some reason, first time image was built successfully).
