From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-rom-manager: init at 2.3.40
Date: Tue, 19 Jul 2022 04:34:00 +0000
Message-ID: <182036.c1188587478@nixpkgs.nixlore.dev>
In-Reply-To: <182036@nixpkgs.nixlore.dev>
References: <182036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182036#issuecomment-1188587478
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions! I changed everything you mentioned except for moving the `src` out of the `let` block. As far as I can tell, I wouldn't be able to inherit `src` in `appimageTools.extract` if it move it. I might be missing something though.
