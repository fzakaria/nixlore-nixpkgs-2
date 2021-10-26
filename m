From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MultiMC bin package
Date: Tue, 26 Oct 2021 16:11:53 +0000
Message-ID: <143022.c952094281@nixpkgs.nixlore.dev>
In-Reply-To: <143022@nixpkgs.nixlore.dev>
References: <143022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143022#issuecomment-952094281
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, maintainer of the multimc derivation here.

Please check out the link above to add a client-id to the application and enable Microsoft login. It's not desirable to package the binary version of MultiMC due to the JDK search path issues mentioned above. Microsoft login works fine when you add your own client ID :)
