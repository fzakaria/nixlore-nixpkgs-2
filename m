From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet ecosystem: various fixes
Date: Mon, 25 Apr 2022 18:28:41 +0000
Message-ID: <170300.c1108902043@nixpkgs.nixlore.dev>
In-Reply-To: <170300@nixpkgs.nixlore.dev>
References: <170300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170300#issuecomment-1108902043
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like some issues with the v3:

```
error: builder for '/nix/store/slk3sjikvjjdsqd5c87mxf4c5ch85mwj-ppy.osu.Game.Resources-2022.407.0.nupkg.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://www.nuget.org/api/v3/package/ppy.osu.Game.Resources/2022.407.0
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download ppy.osu.Game.Resources-2022.407.0.nupkg from any mirror
