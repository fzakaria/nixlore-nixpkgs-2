From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: Error about missing `jschardet` when opening menu/file
Date: Sun, 02 Jan 2022 15:58:46 +0000
Message-ID: <152939.c1003736986@nixpkgs.nixlore.dev>
In-Reply-To: <152939@nixpkgs.nixlore.dev>
References: <152939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152939#issuecomment-1003736986
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I've found out that the bug is due to the `files.autoGuessEncoding` setting being set to `true`. Setting it to `false` works around the issue. 

Still, this seems like a packaging bug that started occurring in the latest VS Code update. I've had this option on for a while, and everything worked right before my last nixpkgs pin update.
