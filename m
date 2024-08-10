From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is set as default for 'inode/directory'. This cannot be configured otherwise
Date: Sat, 10 Aug 2024 17:46:55 +0000
Message-ID: <259239.c2282224240@nixpkgs.nixlore.dev>
In-Reply-To: <259239@nixpkgs.nixlore.dev>
References: <259239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259239#issuecomment-2282224240
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem happened when I installed the application without changing anything.

If you have multiple apps that can handle a given MIME type, you'd have to configure which one you prefer, that's a given. Instructions on how to do so were provided above. Otherwise the system is just guessing which one you want, seems like xdg-* uses alphabetical order by default.

> I don't think it's wise to change default application imperatively

The config mentioned above is the desired target config, so you can use whichever module (NixOS or HM or whatever) to achieve that target config. `MichaelBrunn3r` showed how two examples of how to do so in their original post.
