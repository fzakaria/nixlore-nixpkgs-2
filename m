From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: 0.8.1.2135 -> 1.0.2.2592
Date: Sun, 25 Sep 2022 13:30:23 +0000
Message-ID: <192888.c1257194859@nixpkgs.nixlore.dev>
In-Reply-To: <192888@nixpkgs.nixlore.dev>
References: <192888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192888#issuecomment-1257194859
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since .NET Core is now used, it would be a good idea to refactor this package into a source-built one, using `buildDotnetModule`.
