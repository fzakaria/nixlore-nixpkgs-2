From: "lewiscowper" <lewiscowper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Fri, 08 Apr 2022 14:31:22 +0000
Message-ID: <160876.c1092925663@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1092925663
X-GitHub-Login: lewiscowper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `notify-rust` is used for the [cmd_duration](https://starship.rs/config/#command-duration) module, which has an option to show desktop notifications after particularly long running commands. so I doubt the maintainers would accept a PR removing it. However if you don't use that configuration option, you should be good to go with @Sciencentistguy's fork :)

[Usage](https://github.com/starship/starship/blob/18ad26f98dd1bfcc01e2b092a5b6165a7b093631/src/modules/cmd_duration.rs#L60)
