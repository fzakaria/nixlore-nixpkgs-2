From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrain products cannot start -- "The IDE cannot execute a test script in the directory"
Date: Fri, 09 Sep 2022 12:32:19 +0000
Message-ID: <190316.c1241920838@nixpkgs.nixlore.dev>
In-Reply-To: <190316@nixpkgs.nixlore.dev>
References: <190316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190316#issuecomment-1241920838
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to this issue, I have a workaround for running Rider on my system:
- Using the nonguix channel, install dotnet
- Install rider through flatpak
- Launch using `flatpak --user run --filesystem=~/.guix-profile/share/dotnet com.jetbrains.Rider`
- Manually set the dotnet binary in settings
