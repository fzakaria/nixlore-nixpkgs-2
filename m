From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Fri, 17 Feb 2023 18:39:18 +0000
Message-ID: <202572.c1435084254@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1435084254
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a quick check on the latest version of the liveshare extension, it seems like it no longer uses a .NET binary for the live share functionality and everything got reimplemented in javascript.

If someone else confirms this I think it's safe to just upgrade it and remove the .NET patching from it.

@jraygauthier and/or @deviant can you confirm this as package maintainers?

EDIT: No need for further confirmation, I've found this comment confirming it indeed got removed: https://github.com/MicrosoftDocs/live-share/issues/1272#issuecomment-1312570760
