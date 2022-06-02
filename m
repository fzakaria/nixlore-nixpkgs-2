From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Thu, 02 Jun 2022 05:32:28 +0000
Message-ID: <173889.c1144453777@nixpkgs.nixlore.dev>
In-Reply-To: <173889@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#issuecomment-1144453777
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems ok other than the makeWrapper removal which needs a bit of explanation.

The regression of jackett is new? Maybe override the variables to the old ones for that package?
