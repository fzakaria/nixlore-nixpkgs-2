From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Thu, 31 Dec 2020 15:30:42 +0000
Message-ID: <107892.c752988550@nixpkgs.nixlore.dev>
In-Reply-To: <107892@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#issuecomment-752988550
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, if the common way to extend this program is using `patches`, I think adding an `extraLibs` is also fine. Anything more than this would probably be better done using `overrideAttrs`, since we can consider them "strange user cases".
