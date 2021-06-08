From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.octref.vetur: init at 0.34.1
Date: Tue, 08 Jun 2021 02:09:39 +0000
Message-ID: <126128.c856383081@nixpkgs.nixlore.dev>
In-Reply-To: <126128@nixpkgs.nixlore.dev>
References: <126128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126128#issuecomment-856383081
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would tend to leave it open if you have time to work on this within the week.

One more thing, the way I would tend to test this would be. 
- Remove your global installation of vls (whether done through nixpkgs or npm).
- If the plugin still works without specifying for a global installation of vls,, then the dependency is correctly stated.

Feel free to ping me when you want me to have another look.
